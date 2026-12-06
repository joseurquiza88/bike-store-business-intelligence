set -e; export RPT="$HOME/mnt/02_powerbi/BikeStores_avance_JF.Report" SM="$HOME/mnt/02_powerbi/BikeStores_avance_JF.SemanticModel" IDS="$HOME/new_page_ids.json"
B="$HOME/mnt/02_powerbi/_respaldo_antes_de_paginas"; mkdir -p "$B"; cp "$RPT/definition/report.json" "$RPT/definition/pages/pages.json" "$SM/definition/tables/_Medidas.tmdl" "$B/"
python3 - "$RPT" <<'PYEOF'
import json, hashlib, os, sys

OUT = sys.argv[1]  # .../BikeStores_avance_JF.Report
VC_SCHEMA = "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/visualContainer/2.15.0/schema.json"
PAGE_SCHEMA = "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/page/2.1.0/schema.json"
NAVY, ORANGE, INK = "#0F094A", "#E8833A", "#1B1F24"
W, H = 1920, 1080
M, G = 16, 16


def hid(*parts):
    return hashlib.sha1("|".join(parts).encode()).hexdigest()[:20]


def L(v):
    return {"expr": {"Literal": {"Value": v}}}


def S(v):  # string literal
    return L("'" + v.replace("'", "''") + "'")


def solid(c):
    return {"solid": {"color": L("'" + c + "'")}}


def col(e, p, active=False):
    d = {"field": {"Column": {"Expression": {"SourceRef": {"Entity": e}}, "Property": p}}, "queryRef": f"{e}.{p}", "nativeQueryRef": p}
    if active:
        d["active"] = True
    return d


def mea(p, display=None):
    d = {"field": {"Measure": {"Expression": {"SourceRef": {"Entity": "_Medidas"}}, "Property": p}}, "queryRef": f"_Medidas.{p}", "nativeQueryRef": display or p}
    if display:
        d["displayName"] = display
    return d


def sort(proj, desc=True):
    return {"sort": [{"field": proj["field"], "direction": "Descending" if desc else "Ascending"}], "isDefaultSort": True}


def topn(e, p, measure, n, fname):
    return {
        "name": fname,
        "field": {"Column": {"Expression": {"SourceRef": {"Entity": e}}, "Property": p}},
        "type": "TopN",
        "filter": {
            "Version": 2,
            "From": [
                {"Name": "subquery", "Expression": {"Subquery": {"Query": {
                    "Version": 2,
                    "From": [{"Name": "d", "Entity": e, "Type": 0}, {"Name": "m", "Entity": "_Medidas", "Type": 0}],
                    "Select": [{"Column": {"Expression": {"SourceRef": {"Source": "d"}}, "Property": p}, "Name": "field"}],
                    "OrderBy": [{"Direction": 2, "Expression": {"Measure": {"Expression": {"SourceRef": {"Source": "m"}}, "Property": measure}}}],
                    "Top": n}}}, "Type": 2},
                {"Name": "d", "Entity": e, "Type": 0},
            ],
            "Where": [{"Condition": {"In": {"Expressions": [{"Column": {"Expression": {"SourceRef": {"Source": "d"}}, "Property": p}}], "Table": {"SourceRef": {"Source": "subquery"}}}}}],
        },
    }


def incat(e, p, values, fname):
    return {
        "name": fname,
        "field": {"Column": {"Expression": {"SourceRef": {"Entity": e}}, "Property": p}},
        "type": "Categorical",
        "filter": {
            "Version": 2,
            "From": [{"Name": "v", "Entity": e, "Type": 0}],
            "Where": [{"Condition": {"In": {"Expressions": [{"Column": {"Expression": {"SourceRef": {"Source": "v"}}, "Property": p}}], "Values": [[{"Literal": {"Value": "'" + v + "'"}}] for v in values]}}}],
        },
    }


class Page:
    def __init__(self, key, name):
        self.key, self.name = key, name
        self.id = hid("page", key)
        self.visuals = []
        self.z = 0

    def add(self, vtype, x, y, w, h, query=None, objects=None, vco=None, title=None, filters=None, sortdef=None):
        self.z += 1000
        vid = hid(self.key, str(self.z), vtype)
        visual = {"visualType": vtype}
        if query is not None:
            visual["query"] = {"queryState": query}
            if sortdef:
                visual["query"]["sortDefinition"] = sortdef
        if objects:
            visual["objects"] = objects
        vco = dict(vco or {})
        if title:
            vco["title"] = [{"properties": {"show": L("true"), "text": S(title), "fontSize": L("12D"), "bold": L("true"), "fontColor": solid(INK)}}]
        if vco:
            visual["visualContainerObjects"] = vco
        visual["drillFilterOtherVisuals"] = True
        d = {"$schema": VC_SCHEMA, "name": vid, "position": {"x": x, "y": y, "z": self.z, "height": h, "width": w, "tabOrder": self.z}, "visual": visual}
        if filters:
            d["filterConfig"] = {"filters": filters}
        self.visuals.append(d)
        return d

    def write(self):
        base = os.path.join(OUT, "definition", "pages", self.id)
        os.makedirs(os.path.join(base, "visuals"), exist_ok=True)
        json.dump({"$schema": PAGE_SCHEMA, "name": self.id, "displayName": self.name, "displayOption": "FitToPage", "height": H, "width": W},
                  open(os.path.join(base, "page.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=2)
        for v in self.visuals:
            os.makedirs(os.path.join(base, "visuals", v["name"]), exist_ok=True)
            json.dump(v, open(os.path.join(base, "visuals", v["name"], "visual.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=2)


NOBOX = {"background": [{"properties": {"show": L("false")}}], "border": [{"properties": {"show": L("false")}}], "dropShadow": [{"properties": {"show": L("false")}}]}


def textbox(pg, x, y, w, h, text, size, color, bold=False, align="left"):
    style = {"fontSize": f"{size}pt", "color": color, "fontFamily": "Segoe UI Semibold" if bold else "Segoe UI"}
    if bold:
        style["fontWeight"] = "bold"
    pg.add("textbox", x, y, w, h, objects={"general": [{"properties": {"paragraphs": [{"textRuns": [{"value": text, "textStyle": style}], "horizontalTextAlignment": align}]}}]}, vco=NOBOX)


def header(pg, subtitle, note):
    pg.add("shape", 0, 0, W, 72, objects={
        "shape": [{"properties": {"tileShape": S("rectangle")}}],
        "fill": [{"properties": {"fillColor": solid(NAVY)}, "selector": {"id": "default"}}],
        "outline": [{"properties": {"show": L("false")}}],
    }, vco=NOBOX)
    pg.add("shape", 0, 69, W, 3, objects={
        "shape": [{"properties": {"tileShape": S("rectangle")}}],
        "fill": [{"properties": {"fillColor": solid(ORANGE)}, "selector": {"id": "default"}}],
        "outline": [{"properties": {"show": L("false")}}],
    }, vco=NOBOX)
    textbox(pg, 20, 10, 1000, 52, f"BikeStores  |  {subtitle}", 20, "#FFFFFF", bold=True)
    textbox(pg, 1240, 18, 660, 40, note, 11, "#C9D4E2", align="right")


def slicers(pg, fields):
    x = M
    for e, p in fields:
        w = 250
        pg.add("slicer", x, 84, w, 60, query={"Values": {"projections": [col(e, p, True)]}},
               objects={"data": [{"properties": {"mode": S("Dropdown")}}]},
               vco={"border": [{"properties": {"show": L("true"), "color": solid("#CBD2DA")}}], "background": [{"properties": {"show": L("true")}}]})
        x += w + 12


def kpis(pg, measures):
    pg.add("cardVisual", M, 156, W - 2 * M, 116, query={"Data": {"projections": [mea(*m) if isinstance(m, tuple) else mea(m) for m in measures]}},
           objects={
               "shapeCustomRectangle": [{"properties": {"rectangleRoundedCurve": L("8L")}, "selector": {"id": "default"}}],
               "outline": [{"properties": {"lineColor": solid("#E1E4E8"), "weight": L("1D")}, "selector": {"id": "default"}}],
               "accentBar": [{"properties": {"show": L("true"), "position": S("Top"), "color": solid(NAVY), "width": L("4D")}, "selector": {"id": "default"}}],
           },
           vco={"background": [{"properties": {"show": L("false")}}], "border": [{"properties": {"show": L("false")}}]})


R1Y, R2Y, RH = 288, 684, 380
TW = W - 2 * M
C3 = (TW - 2 * G) / 3
C1 = (TW - G) / 3
C2 = TW - G - C1
LABELS = {"labels": [{"properties": {"show": L("true")}}]}


def cols3(i):
    return M + i * (C3 + G), C3


def cols12(i):  # 1fr 2fr
    return (M, C1) if i == 0 else (M + C1 + G, C2)


def cols21(i):  # 2fr 1fr
    return (M, C2) if i == 0 else (M + C2 + G, C1)


def bar(pg, x, y, w, title, e, p, measure, n=None, labels=True):
    c, v = col(e, p, True), mea(measure)
    f = [topn(e, p, measure, n, hid(pg.key, title, "f"))] if n else None
    pg.add("clusteredBarChart", x, y, w, RH, query={"Category": {"projections": [c]}, "Y": {"projections": [v]}},
           objects=LABELS if labels else None, title=title, filters=f, sortdef=sort(v))


def column(pg, x, y, w, title, e, p, measures, series=None, sort_cat=True, labels=True):
    c = col(e, p, True)
    q = {"Category": {"projections": [c]}, "Y": {"projections": [mea(m) for m in measures]}}
    if series:
        q["Series"] = {"projections": [col(*series)]}
    pg.add("clusteredColumnChart", x, y, w, RH, query=q, objects=LABELS if labels else None, title=title,
           sortdef=sort(c, desc=False) if sort_cat else sort(q["Y"]["projections"][0]))


def line(pg, x, y, w, title, measure, series=None):
    c = col("DimCalendario", "Año-Mes", True)
    q = {"Category": {"projections": [c]}, "Y": {"projections": [mea(measure)]}}
    if series:
        q["Series"] = {"projections": [col(*series)]}
    pg.add("lineChart", x, y, w, RH, query=q, title=title, sortdef=sort(c, desc=False))


def combo(pg, x, y, w, title, e, p, ycol, yline, sort_cat=True):
    c = col(e, p, True)
    q = {"Category": {"projections": [c]}, "Y": {"projections": [mea(ycol)]}, "Y2": {"projections": [mea(yline)]}}
    pg.add("lineClusteredColumnComboChart", x, y, w, RH, query=q, title=title, sortdef=sort(c, desc=False) if sort_cat else None)


def donut(pg, x, y, w, title, e, p, measure):
    c, v = col(e, p, True), mea(measure)
    pg.add("donutChart", x, y, w, RH, query={"Category": {"projections": [c]}, "Y": {"projections": [v]}}, title=title, sortdef=sort(v))


def table(pg, x, y, w, title, projs, sortby=None, desc=True, filters=None):
    pg.add("tableEx", x, y, w, RH, query={"Values": {"projections": projs}}, title=title, filters=filters,
           sortdef=sort(sortby, desc) if sortby else None)


def matrix(pg, x, y, w, title, rows, colsf, values):
    q = {"Rows": {"projections": rows}, "Values": {"projections": values}}
    if colsf:
        q["Columns"] = {"projections": colsf}
    pg.add("pivotTable", x, y, w, RH, query=q, title=title)


STD = [("DimCalendario", "Año"), ("DimCalendario", "Trimestre"), ("DimTienda", "store_name"), ("DimProducto", "category_name"), ("DimProducto", "brand_name")]
NOTE = "Pedidos completados · ene 2016 – mar 2018"
pages = []

# 1 Resumen
p = Page("resumen", "Resumen"); pages.append(p)
header(p, "Resumen ejecutivo", NOTE); slicers(p, STD)
kpis(p, ["Ingresos", ("Pedidos", "Pedidos completados"), "Ticket Promedio", "Unidades Vendidas", "Monto Descontado", "Clientes Únicos"])
x, w = cols12(1)
combo(p, M, R1Y, C2, "Ingresos mensuales vs año anterior", "DimCalendario", "Año-Mes", "Ingresos", "Ingresos Año Anterior")
bar(p, M + C2 + G, R1Y, C1, "Ingresos por tienda", "DimTienda", "store_name", "Ingresos")
bar(p, *cols3(0)[:1], R2Y, C3, "Ingresos por categoría", "DimProducto", "category_name", "Ingresos")
bar(p, cols3(1)[0], R2Y, C3, "Top 5 marcas", "DimProducto", "brand_name", "Ingresos", n=5)
matrix(p, cols3(2)[0], R2Y, C3, "Ingresos por año y trimestre", [col("DimCalendario", "Año")], [col("DimCalendario", "Trimestre")], [mea("Ingresos")])

# 2 Productos
p = Page("productos", "Productos"); pages.append(p)
header(p, "Productos y categorías", NOTE); slicers(p, STD + [("DimProducto", "model_year")])
kpis(p, ["Productos Vendidos", "Productos sin Venta", "Precio Promedio Unitario", "Precio Lista Promedio", "Descuento %", "Monto Descontado"])
bar(p, cols3(0)[0], R1Y, C3, "Top 10 productos por ingresos", "DimProducto", "product_name", "Ingresos", n=10)
p.add("treemap", cols3(1)[0], R1Y, C3, RH, query={"Group": {"projections": [col("DimProducto", "category_name", True)]}, "Values": {"projections": [mea("Ingresos")]}}, objects=LABELS, title="Mezcla de ingresos por categoría")
column(p, cols3(2)[0], R1Y, C3, "Ingresos por año de modelo", "DimProducto", "model_year", ["Ingresos"])
combo(p, M, R2Y, C1, "Descuento otorgado vs unidades vendidas", "Ventas", "Rango Descuento", "Monto Descontado", "Unidades Vendidas", sort_cat=False)
matrix(p, M + C1 + G, R2Y, C2, "Detalle por categoría y marca", [col("DimProducto", "category_name"), col("DimProducto", "brand_name")], None,
       [mea("Ingresos"), mea("Unidades Vendidas"), mea("Precio Promedio Unitario"), mea("Descuento %"), mea("Variación % YoY"), mea("% del Total Categorías")])

# 3 Tiendas y vendedores
p = Page("tiendas", "Tiendas y vendedores"); pages.append(p)
header(p, "Tiendas y vendedores", NOTE); slicers(p, [("DimCalendario", "Año"), ("DimCalendario", "Trimestre"), ("DimTienda", "store_name"), ("DimVendedor", "Nombre Completo"), ("DimProducto", "category_name")])
kpis(p, ["Ingresos", "Vendedores Activos", "Ingreso por Vendedor", "Pedidos por Vendedor", "Ticket Promedio", ("Pedidos", "Pedidos completados")])
column(p, M, R1Y, C1, "Ingresos por tienda y año", "DimTienda", "store_name", ["Ingresos"], series=("DimCalendario", "Año"), labels=False)
line(p, M + C1 + G, R1Y, C2, "Evolución mensual de ingresos por tienda", "Ingresos", series=("DimTienda", "store_name"))
bar(p, M, R2Y, C1, "Ranking de vendedores", "DimVendedor", "Nombre Completo", "Ingresos")
ing = mea("Ingresos")
table(p, M + C1 + G, R2Y, C2, "Desempeño por vendedor",
      [col("DimVendedor", "Nombre Completo"), col("DimTienda", "store_name"), mea("Pedidos"), ing, mea("Ticket Promedio"), mea("Descuento %"), mea("% del Total Tiendas")], sortby=ing)

# 4 Clientes
p = Page("clientes", "Clientes"); pages.append(p)
header(p, "Clientes", NOTE); slicers(p, [("DimCalendario", "Año"), ("DimCalendario", "Trimestre"), ("DimCliente", "state"), ("DimCliente", "city"), ("DimTienda", "store_name")])
kpis(p, ["Clientes Únicos", "Ingreso por Cliente", "Ticket Promedio", "Unidades por Pedido", ("Pedidos", "Pedidos completados"), "Ingresos"])
donut(p, M, R1Y, C1, "Ingresos por estado", "DimCliente", "state", "Ingresos")
column(p, M + C1 + G, R1Y, C2, "Clientes por mes", "DimCalendario", "Año-Mes", ["Clientes Únicos"], labels=False)
bar(p, M, R2Y, C1, "Top 8 ciudades por ingresos", "DimCliente", "city", "Ingresos", n=8)
ing = mea("Ingresos")
table(p, M + C1 + G, R2Y, C2, "Clientes con mayor compra",
      [col("DimCliente", "Nombre Completo"), col("DimCliente", "city"), col("DimCliente", "state"), mea("Pedidos"), mea("Unidades Vendidas"), ing], sortby=ing,
      filters=[topn("DimCliente", "Nombre Completo", "Ingresos", 10, hid("clientes", "topcli"))])

# 5 Pedidos y envíos
p = Page("operaciones", "Pedidos y envíos"); pages.append(p)
header(p, "Pedidos y envíos", "Incluye todos los estados de pedido")
slicers(p, [("DimCalendario", "Año"), ("DimCalendario", "Trimestre"), ("DimTienda", "store_name"), ("Ventas", "Estado Pedido"), ("DimVendedor", "Nombre Completo")])
kpis(p, ["Pedidos Totales", "% Pedidos Completados", "Pedidos Abiertos", "% Pedidos Rechazados", "Días de Envío Prom", "% Entregas Tardías"])
donut(p, M, R1Y, C1, "Pedidos por estado", "Ventas", "Estado Pedido", "Pedidos Totales")
line(p, M + C1 + G, R1Y, C2, "% de entregas tardías por mes", "% Entregas Tardías")
bar(p, cols3(0)[0], R2Y, C3, "% de entregas tardías por tienda", "DimTienda", "store_name", "% Entregas Tardías")
bar(p, cols3(1)[0], R2Y, C3, "Días de envío promedio por tienda", "DimTienda", "store_name", "Días de Envío Prom")
od = col("Ventas", "order_date")
table(p, cols3(2)[0], R2Y, C3, "Pedidos abiertos (pendientes y en proceso)",
      [col("Ventas", "order_id"), od, col("DimTienda", "store_name"), col("Ventas", "Estado Pedido")], sortby=od, desc=False,
      filters=[incat("Ventas", "Estado Pedido", ["Pendiente", "En proceso"], hid("ops", "abiertos"))])

# 6 Inventario
p = Page("inventario", "Inventario"); pages.append(p)
header(p, "Inventario", "Inventario actual: no depende del filtro de fechas")
slicers(p, [("DimTienda", "store_name"), ("DimProducto", "category_name"), ("DimProducto", "brand_name")])
kpis(p, ["Stock Total", "Valor Inventario", "Productos sin Stock", "Unidades Promedio Mes", "Cobertura Meses", "Productos en Catálogo"])
bar(p, M, R1Y, C1, "Stock por tienda", "DimTienda", "store_name", "Stock Total")
column(p, M + C1 + G, R1Y, C2, "Stock actual vs unidades vendidas por categoría", "DimProducto", "category_name", ["Stock Total", "Unidades Vendidas"], sort_cat=False)
ua = mea("Unidades Vendidas Agotados", "Unidades vendidas")
table(p, M, R2Y, C2, "Productos sin stock que sí se venden",
      [col("DimProducto", "product_name"), col("DimTienda", "store_name"), col("DimProducto", "category_name"), ua], sortby=ua)
bar(p, M + C2 + G, R2Y, C1, "Valor del inventario por marca", "DimProducto", "brand_name", "Valor Inventario")

for pg in pages:
    pg.write()
json.dump([pg.id for pg in pages], open(os.environ.get("IDS", os.path.join(OUT, "new_page_ids.json")), "w"))
print("pages", [(pg.name, pg.id, len(pg.visuals)) for pg in pages])
PYEOF
python3 - <<'PYEOF'
import json, os
RPT = os.environ["RPT"]; SM = os.environ["SM"]
D = RPT + "/definition/"
new = json.load(open(os.environ["IDS"]))
pj = json.load(open(D + "pages/pages.json", encoding="utf-8"))
pj["pageOrder"] = new + [p for p in pj["pageOrder"] if p not in new]; pj["activePageName"] = new[0]
json.dump(pj, open(D + "pages/pages.json", "w", encoding="utf-8"), ensure_ascii=False, indent=2)
r = json.load(open(D + "report.json", encoding="utf-8"))
rv = r["themeCollection"]["baseTheme"]["reportVersionAtImport"]
r["themeCollection"]["customTheme"] = {"name": "BikeStores_Tema.json", "reportVersionAtImport": rv, "type": "RegisteredResources"}
if not any(p["name"] == "RegisteredResources" for p in r["resourcePackages"]):
    r["resourcePackages"].append({"name": "RegisteredResources", "type": "RegisteredResources", "items": [{"name": "BikeStores_Tema.json", "path": "BikeStores_Tema.json", "type": "CustomTheme"}]})
json.dump(r, open(D + "report.json", "w", encoding="utf-8"), ensure_ascii=False, indent=2)
theme = {"name": "BikeStores", "dataColors": ["#0F094A", "#E8833A", "#7F9BBE", "#3D5B82", "#A9BCD3", "#B3261E", "#1E6B3A", "#5A7AA3"],
         "background": "#FFFFFF", "foreground": "#1B1F24", "tableAccent": "#0F094A", "good": "#1E6B3A", "bad": "#B3261E", "neutral": "#E8833A",
         "visualStyles": {"page": {"*": {"background": [{"color": {"solid": {"color": "#F4F5F7"}}, "transparency": 0}]}},
                          "*": {"*": {"border": [{"show": True, "color": {"solid": {"color": "#E1E4E8"}}, "radius": 8}]}}}}
os.makedirs(RPT + "/StaticResources/RegisteredResources", exist_ok=True)
json.dump(theme, open(RPT + "/StaticResources/RegisteredResources/BikeStores_Tema.json", "w", encoding="utf-8"), ensure_ascii=False, indent=2)
t = SM + "/definition/tables/_Medidas.tmdl"
s = open(t, encoding="utf-8", newline="").read()
if "Unidades Vendidas Agotados" not in s:
    block = ("\t/// Unidades vendidas de combinaciones tienda-producto que hoy tienen stock en cero.\r\n"
             "\tmeasure 'Unidades Vendidas Agotados' = IF ( NOT ISBLANK ( [Stock Total] ) && [Stock Total] = 0, [Unidades Vendidas] )\r\n"
             "\t\tformatString: #,0\r\n\t\tdisplayFolder: Inventario\r\n\t\tlineageTag: 7c1e2a90-4b6d-4f3a-9e21-5d8b6f0a3c41\r\n\r\n")
    s = s.replace("\tcolumn x\r\n", block + "\tcolumn x\r\n", 1)
    open(t, "w", encoding="utf-8", newline="").write(s)
print("ok", len(new), "páginas;", "medida" , "Unidades Vendidas Agotados" in open(t, encoding="utf-8").read())
PYEOF
ls "$RPT/definition/pages"; ls "$B"
