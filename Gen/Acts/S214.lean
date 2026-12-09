import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Decreto 49441/1969: Decreto n.º 49441 - Diário do Governo n.º 292/1969, Série I de 1969-12-16. -/
def a102038 : Act := { key := "Decreto 49441/1969", title := "Decreto n.º 49441 - Diário do Governo n.º 292/1969, Série I de 1969-12-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-16", refs := [{ act := "Decreto 49441/1969", art := "195", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "196", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "252", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "251", sub := "n3", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "255", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "256", sub := "", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "104", sub := "", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "128", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "127", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "261", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "262", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "444", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "445", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "475", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "477", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "774", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "775", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "786", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "787", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "791", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "792", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "788", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "789", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "813", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "814", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "865", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "861", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "862", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "475", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "131", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "132", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "158", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "165", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "166", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "194", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "196", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "198", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "199", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "201", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "258", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "259", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "125", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "126", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "127", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "175", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "176", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "193", status := .inForce, vigor := "1969-12-16", refs := [{ act := "Decreto 49441/1969", art := "194", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "208", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "209", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "210", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "262", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "266", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "267", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "268", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "304", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "308", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "321", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "392", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "404", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "405", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "406", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "407", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "408", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "410", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "448", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "531", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "600", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "679", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "680", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "770", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "772", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "786", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "787", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "788", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "789", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "803", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "804", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "813", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "834", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "858", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "860", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "861", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "862", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "876", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "877", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "880", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "884", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "895", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "929", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "939", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "989", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "122", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "143", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-16", refs := [{ act := "Decreto 49441/1969", art := "86", sub := "", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "175", sub := "", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "289", sub := "", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "188", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "118", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "119", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "121", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "121", sub := "n3", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "127", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "128", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "129", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "163", sub := "n4", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "255", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "255", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "257", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "22", sub := "n3", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "88", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "97", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "106", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "120", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "188", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "205", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "224", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "233", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "261", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "339", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "348", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "401", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "420", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "435", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "444", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "526", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "541", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "615", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "788", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "792", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "855", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "861", sub := "n2", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "54", sub := "n1", ctx := "decreto" }, { act := "Decreto 49441/1969", art := "148", sub := "n3", ctx := "decreto" }] }
] }

/-- Decreto 49442/1969: Decreto n.º 49442 - Diário do Governo n.º 292/1969, Série I de 1969-12-16. -/
def a102039 : Act := { key := "Decreto 49442/1969", title := "Decreto n.º 49442 - Diário do Governo n.º 292/1969, Série I de 1969-12-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-16", refs := [] }
] }

/-- Decreto 49443/1969: Decreto n.º 49443 - Diário do Governo n.º 292/1969, Série I de 1969-12-16. -/
def a102040 : Act := { key := "Decreto 49443/1969", title := "Decreto n.º 49443 - Diário do Governo n.º 292/1969, Série I de 1969-12-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-16", refs := [{ act := "Decreto 49443/1969", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-16", refs := [{ act := "DL 46312/1965", art := "3", sub := "", ctx := "" }, { act := "DL 46312/1965", art := "21", sub := "n1", ctx := "" }] }
] }

/-- Decreto 49444/1969: Decreto n.º 49444 - Diário do Governo n.º 293/1969, Série I de 1969-12-17. -/
def a102048 : Act := { key := "Decreto 49444/1969", title := "Decreto n.º 49444 - Diário do Governo n.º 293/1969, Série I de 1969-12-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-17", refs := [] }
] }

/-- Decreto 49445/1969: Decreto n.º 49445 - Diário do Governo n.º 294/1969, Série I de 1969-12-18. -/
def a102054 : Act := { key := "Decreto 49445/1969", title := "Decreto n.º 49445 - Diário do Governo n.º 294/1969, Série I de 1969-12-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 49445/1969", art := "216", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 49446/1969: Decreto n.º 49446 - Diário do Governo n.º 294/1969, Série I de 1969-12-18. -/
def a102055 : Act := { key := "Decreto 49446/1969", title := "Decreto n.º 49446 - Diário do Governo n.º 294/1969, Série I de 1969-12-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 49446/1969", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 49446/1969", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 49446/1969", art := "10", sub := "a", ctx := "decreto" }, { act := "Decreto 49446/1969", art := "10", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 49446/1969", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 49446/1969", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "21-A", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 45575/1964", art := "9", sub := "", ctx := "" }, { act := "Decreto 45575/1964", art := "30", sub := "", ctx := "" }, { act := "Decreto 45575/1964", art := "40", sub := "", ctx := "" }, { act := "Decreto 46849/1966", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 45575/1964", art := "9", sub := "", ctx := "" }, { act := "Decreto 49446/1969", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 49446/1969", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 49446/1969", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 49446/1969", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 49446/1969", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1969-12-18", refs := [{ act := "Decreto 49446/1969", art := "5", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1969-12-18", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1969-12-18", refs := [] }
] }

/-- Decreto 49447/1969: Decreto n.º 49447 - Diário do Governo n.º 295/1969, Série I de 1969-12-19. -/
def a102058 : Act := { key := "Decreto 49447/1969", title := "Decreto n.º 49447 - Diário do Governo n.º 295/1969, Série I de 1969-12-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-19", refs := [{ act := "Decreto 47548/1967", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-19", refs := [] }
] }

/-- Decreto 49448/1969: Decreto n.º 49448 - Diário do Governo n.º 295/1969, Série I de 1969-12-19. -/
def a102059 : Act := { key := "Decreto 49448/1969", title := "Decreto n.º 49448 - Diário do Governo n.º 295/1969, Série I de 1969-12-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-19", refs := [] }
] }

/-- Decreto 49449/1969: Decreto n.º 49449 - Diário do Governo n.º 295/1969, Série I de 1969-12-19. -/
def a102060 : Act := { key := "Decreto 49449/1969", title := "Decreto n.º 49449 - Diário do Governo n.º 295/1969, Série I de 1969-12-19.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-19", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-19", refs := [] }
] }

/-- Decreto 49450/1969: Decreto n.º 49450 - Diário do Governo n.º 295/1969, Série I de 1969-12-19. -/
def a102062 : Act := { key := "Decreto 49450/1969", title := "Decreto n.º 49450 - Diário do Governo n.º 295/1969, Série I de 1969-12-19.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-19", refs := [] }
] }

/-- Decreto 49451/1969: Decreto n.º 49451 - Diário do Governo n.º 297/1969, Série I de 1969-12-22. -/
def a102076 : Act := { key := "Decreto 49451/1969", title := "Decreto n.º 49451 - Diário do Governo n.º 297/1969, Série I de 1969-12-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-22", refs := [] }
] }

/-- Portaria 24478/1969: Portaria n.º 24478 - Diário do Governo n.º 298/1969, Série I de 1969-12-23. -/
def a102086 : Act := { key := "Portaria 24478/1969", title := "Portaria n.º 24478 - Diário do Governo n.º 298/1969, Série I de 1969-12-23.", articles := [
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-23", refs := [] },
    { ctx := "decreto", label := "5-A", status := .inForce, vigor := "1969-12-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-23", refs := [] }
] }

/-- Decreto 49452/1969: Decreto n.º 49452 - Diário do Governo n.º 298/1969, Série I de 1969-12-23. -/
def a102090 : Act := { key := "Decreto 49452/1969", title := "Decreto n.º 49452 - Diário do Governo n.º 298/1969, Série I de 1969-12-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-23", refs := [] }
] }

/-- Decreto 49453/1969: Decreto n.º 49453 - Diário do Governo n.º 298/1969, Série I de 1969-12-23. -/
def a102091 : Act := { key := "Decreto 49453/1969", title := "Decreto n.º 49453 - Diário do Governo n.º 298/1969, Série I de 1969-12-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-23", refs := [] }
] }

/-- Decreto 49454/1969: Decreto n.º 49454 - Diário do Governo n.º 298/1969, Série I de 1969-12-23. -/
def a102092 : Act := { key := "Decreto 49454/1969", title := "Decreto n.º 49454 - Diário do Governo n.º 298/1969, Série I de 1969-12-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-23", refs := [] }
] }

/-- DL 49459/1969: Decreto-Lei n.º 49459 - Diário do Governo n.º 299/1969, Série I de 1969-12-24. -/
def a102098 : Act := { key := "DL 49459/1969", title := "Decreto-Lei n.º 49459 - Diário do Governo n.º 299/1969, Série I de 1969-12-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-24", refs := [{ act := "DL 49459/1969", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-24", refs := [] }
] }

/-- Lei 2145/1969: Lei n.º 2145 - Diário do Governo n.º 299/1969, Série I de 1969-12-24. -/
def a102099 : Act := { key := "Lei 2145/1969", title := "Lei n.º 2145 - Diário do Governo n.º 299/1969, Série I de 1969-12-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Lei 2145/1969", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Decreto 46091/1964", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Lei 2145/1969", art := "13", sub := "n2/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1969-12-24", refs := [] }
] }

/-- Portaria 24480/1969: Portaria n.º 24480 - Diário do Governo n.º 299/1969, Série I de 1969-12-24. -/
def a102101 : Act := { key := "Portaria 24480/1969", title := "Portaria n.º 24480 - Diário do Governo n.º 299/1969, Série I de 1969-12-24.", articles := [
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Portaria 24480/1969", art := "4", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Portaria 24480/1969", art := "5", sub := "n2", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "5", sub := "n3", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "5", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Portaria 24480/1969", art := "6", sub := "n2", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Portaria 24480/1969", art := "7", sub := "n2", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "7", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Portaria 24480/1969", art := "9", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Portaria 24480/1969", art := "3", sub := "n2", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "3", sub := "n4", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "3", sub := "n5", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "3", sub := "n6", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "4", sub := "n1", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "6", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-24", refs := [{ act := "Portaria 24480/1969", art := "8", sub := "n3", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "9", sub := "n1", ctx := "decreto" }, { act := "Portaria 24480/1969", art := "9", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-24", refs := [] }
] }

/-- DL 49455/1969: Decreto-Lei n.º 49455 - Diário do Governo n.º 299/1969, Série I de 1969-12-24. -/
def a102102 : Act := { key := "DL 49455/1969", title := "Decreto-Lei n.º 49455 - Diário do Governo n.º 299/1969, Série I de 1969-12-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-24", refs := [] }
] }

/-- DL 49456/1969: Decreto-Lei n.º 49456 - Diário do Governo n.º 299/1969, Série I de 1969-12-24. -/
def a102103 : Act := { key := "DL 49456/1969", title := "Decreto-Lei n.º 49456 - Diário do Governo n.º 299/1969, Série I de 1969-12-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-24", refs := [{ act := "DL 49456/1969", art := "334", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-24", refs := [{ act := "DL 49456/1969", art := "286", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-24", refs := [{ act := "DL 49456/1969", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-24", refs := [] }
] }

/-- DL 49457/1969: Decreto-Lei n.º 49457 - Diário do Governo n.º 299/1969, Série I de 1969-12-24. -/
def a102106 : Act := { key := "DL 49457/1969", title := "Decreto-Lei n.º 49457 - Diário do Governo n.º 299/1969, Série I de 1969-12-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1969-12-24", refs := [] }
] }

/-- DL 49458/1969: Decreto-Lei n.º 49458 - Diário do Governo n.º 299/1969, Série I de 1969-12-24. -/
def a102107 : Act := { key := "DL 49458/1969", title := "Decreto-Lei n.º 49458 - Diário do Governo n.º 299/1969, Série I de 1969-12-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-24", refs := [{ act := "DL 49458/1969", art := "4", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 49460/1969: Decreto n.º 49460 - Diário do Governo n.º 300/1969, Série I de 1969-12-26. -/
def a102115 : Act := { key := "Decreto 49460/1969", title := "Decreto n.º 49460 - Diário do Governo n.º 300/1969, Série I de 1969-12-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-26", refs := [] }
] }

/-- Decreto 49463/1969: Decreto n.º 49463 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102119 : Act := { key := "Decreto 49463/1969", title := "Decreto n.º 49463 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [{ act := "DL 48912/1969", art := "7", sub := "", ctx := "" }, { act := "DL 48912/1969", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49463/1969", art := "1", sub := "", ctx := "" }, { act := "DL 48912/1969", art := "40", sub := "", ctx := "" }, { act := "DL 48912/1969", art := "49", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49463/1969", art := "1", sub := "n3", ctx := "" }, { act := "DL 48912/1969", art := "64", sub := "", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/a", ctx := "decreto" }, { act := "Decreto 49463/1969", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/a", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/g", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/n", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/o", ctx := "" }, { act := "DL 48912/1969", art := "40", sub := "", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/h", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/j", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/l", ctx := "" }, { act := "DL 48912/1969", art := "14", sub := "", ctx := "" }, { act := "Decreto 49463/1969", art := "3", sub := "n1/i", ctx := "" }, { act := "DL 48912/1969", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- DL 49462/1969: Decreto-Lei n.º 49462 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102120 : Act := { key := "DL 49462/1969", title := "Decreto-Lei n.º 49462 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- DL 49471/1969: Decreto-Lei n.º 49471 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102121 : Act := { key := "DL 49471/1969", title := "Decreto-Lei n.º 49471 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "288", status := .inForce, vigor := "1969-12-27", refs := [{ act := "DL 49471/1969", art := "276", sub := "", ctx := "decreto" }] }
] }

/-- DL 49461/1969: Decreto-Lei n.º 49461 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102122 : Act := { key := "DL 49461/1969", title := "Decreto-Lei n.º 49461 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- DL 49464/1969: Decreto-Lei n.º 49464 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102123 : Act := { key := "DL 49464/1969", title := "Decreto-Lei n.º 49464 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- DL 49465/1969: Decreto-Lei n.º 49465 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102124 : Act := { key := "DL 49465/1969", title := "Decreto-Lei n.º 49465 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- DL 49466/1969: Decreto-Lei n.º 49466 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102125 : Act := { key := "DL 49466/1969", title := "Decreto-Lei n.º 49466 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- DL 49467/1969: Decreto-Lei n.º 49467 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102126 : Act := { key := "DL 49467/1969", title := "Decreto-Lei n.º 49467 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [{ act := "DL 49467/1969", art := "132", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "286", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "288", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- Decreto 49468/1969: Decreto n.º 49468 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102127 : Act := { key := "Decreto 49468/1969", title := "Decreto n.º 49468 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [{ act := "DL 48166/1967", art := "12", sub := "n3", ctx := "" }] }
] }

/-- Decreto 49469/1969: Decreto n.º 49469 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102128 : Act := { key := "Decreto 49469/1969", title := "Decreto n.º 49469 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "130", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "128", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "36", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "38", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "39", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "41", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "105", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "106", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "104", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "261", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "262", sub := "n4", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "936", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "937", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "37", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "36", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "194", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "32", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "33", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "45", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "38-A", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "458", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "261", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "181", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "185", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "281", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "120", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "122", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "108", sub := "", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "171", sub := "", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "203", sub := "", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "173", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "1", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "120", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "84", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "19", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "36", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "36", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "46", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "47", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "71", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "178", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "178", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "261", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "289", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "38", sub := "n6", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "39", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "38", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "453", sub := "n3", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "861", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "146", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "147", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "147", sub := "n3", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "148", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "148", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "149", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "149", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "150", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "150", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "150", sub := "n3", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "151", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "151", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "151", sub := "n3", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "152", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "153", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "153", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "158", sub := "n3", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "156", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "156", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "157", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "278", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "278", sub := "n3", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "279", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "24", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "54", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "861", sub := "n2", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "185", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "5", sub := "n1", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "12", sub := "n9", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Decreto 49469/1969", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 49469/1969", art := "11", sub := "n3", ctx := "decreto" }] }
] }

/-- DL 49470/1969: Decreto-Lei n.º 49470 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102129 : Act := { key := "DL 49470/1969", title := "Decreto-Lei n.º 49470 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- Portaria 24486/1969: Portaria n.º 24486 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102132 : Act := { key := "Portaria 24486/1969", title := "Portaria n.º 24486 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [{ act := "Portaria 24486/1969", art := "4", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- Decreto 49472/1969: Decreto n.º 49472 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102135 : Act := { key := "Decreto 49472/1969", title := "Decreto n.º 49472 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- DL 49473/1969: Decreto-Lei n.º 49473 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102136 : Act := { key := "DL 49473/1969", title := "Decreto-Lei n.º 49473 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- Decreto 49474/1969: Decreto n.º 49474 - Diário do Governo n.º 301/1969, Série I de 1969-12-27. -/
def a102141 : Act := { key := "Decreto 49474/1969", title := "Decreto n.º 49474 - Diário do Governo n.º 301/1969, Série I de 1969-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1969-12-27", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1969-12-27", refs := [] }
] }

/-- Portaria 24491/1969: Portaria n.º 24491 - Diário do Governo n.º 302/1969, Série I de 1969-12-29. -/
def a102145 : Act := { key := "Portaria 24491/1969", title := "Portaria n.º 24491 - Diário do Governo n.º 302/1969, Série I de 1969-12-29.", articles := [
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1969-12-29", refs := [] }
] }

/-- Portaria 24492/1969: Portaria n.º 24492 - Diário do Governo n.º 302/1969, Série I de 1969-12-29. -/
def a102146 : Act := { key := "Portaria 24492/1969", title := "Portaria n.º 24492 - Diário do Governo n.º 302/1969, Série I de 1969-12-29.", articles := [
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1969-12-29", refs := [{ act := "Portaria 24492/1969", art := "136", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 24493/1969: Portaria n.º 24493 - Diário do Governo n.º 302/1969, Série I de 1969-12-29. -/
def a102149 : Act := { key := "Portaria 24493/1969", title := "Portaria n.º 24493 - Diário do Governo n.º 302/1969, Série I de 1969-12-29.", articles := [
    { ctx := "decreto", label := "2032", status := .inForce, vigor := "1969-12-29", refs := [{ act := "Portaria 24493/1969", art := "74", sub := "", ctx := "decreto" }, { act := "Portaria 24493/1969", art := "2032", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "2033", status := .inForce, vigor := "1969-12-29", refs := [{ act := "Portaria 24493/1969", art := "9", sub := "n1", ctx := "decreto" }, { act := "Portaria 24493/1969", art := "2781", sub := "n1", ctx := "decreto" }] }
] }

/-- Portaria 24494/1969: Portaria n.º 24494 - Diário do Governo n.º 302/1969, Série I de 1969-12-29. -/
def a102150 : Act := { key := "Portaria 24494/1969", title := "Portaria n.º 24494 - Diário do Governo n.º 302/1969, Série I de 1969-12-29.", articles := [
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-29", refs := [{ act := "Decreto 45664/1964", art := "144", sub := "", ctx := "" }, { act := "Decreto 45664/1964", art := "146", sub := "a", ctx := "" }, { act := "Decreto 48277/1968", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-29", refs := [{ act := "Portaria 24494/1969", art := "9", sub := "n2", ctx := "decreto" }] }
] }

/-- Portaria 24495/1969: Portaria n.º 24495 - Diário do Governo n.º 302/1969, Série I de 1969-12-29. -/
def a102151 : Act := { key := "Portaria 24495/1969", title := "Portaria n.º 24495 - Diário do Governo n.º 302/1969, Série I de 1969-12-29.", articles := [
    { ctx := "decreto", label := "160", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "253", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "271", status := .inForce, vigor := "1969-12-29", refs := [{ act := "Portaria 24495/1969", art := "317", sub := "", ctx := "decreto" }, { act := "Portaria 24495/1969", art := "45", sub := "n1", ctx := "decreto" }, { act := "Portaria 24495/1969", art := "306", sub := "n2", ctx := "decreto" }, { act := "Portaria 24495/1969", art := "121", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 49475/1969: Decreto-Lei n.º 49475 - Diário do Governo n.º 302/1969, Série I de 1969-12-29. -/
def a102157 : Act := { key := "DL 49475/1969", title := "Decreto-Lei n.º 49475 - Diário do Governo n.º 302/1969, Série I de 1969-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-29", refs := [{ act := "DL 49475/1969", art := "2", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-29", refs := [] }
] }

/-- Portaria 24497/1969: Portaria n.º 24497 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102163 : Act := { key := "Portaria 24497/1969", title := "Portaria n.º 24497 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Portaria 24497/1969", art := "3", sub := "n4", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "3", sub := "n6", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "3", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Portaria 24497/1969", art := "4", sub := "n2", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Portaria 24497/1969", art := "5", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Portaria 24497/1969", art := "8", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Portaria 24497/1969", art := "10", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Portaria 24497/1969", art := "1", sub := "n2", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "1", sub := "n3", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "1", sub := "n4", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "3", sub := "n3", ctx := "decreto" }, { act := "Portaria 24497/1969", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- Portaria 24498/1969: Portaria n.º 24498 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102164 : Act := { key := "Portaria 24498/1969", title := "Portaria n.º 24498 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "188", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- DL 49476/1969: Decreto-Lei n.º 49476 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102165 : Act := { key := "DL 49476/1969", title := "Decreto-Lei n.º 49476 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "3", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "14", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "52", sub := "n3/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "38", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "48", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49476/1969", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- DL 49477/1969: Decreto-Lei n.º 49477 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102166 : Act := { key := "DL 49477/1969", title := "Decreto-Lei n.º 49477 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49410/1969", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- DL 49478/1969: Decreto-Lei n.º 49478 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102167 : Act := { key := "DL 49478/1969", title := "Decreto-Lei n.º 49478 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49411/1969", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49478/1969", art := "1", sub := "", ctx := "decreto" }, { act := "DL 49478/1969", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49411/1969", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- DL 49479/1969: Decreto-Lei n.º 49479 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102168 : Act := { key := "DL 49479/1969", title := "Decreto-Lei n.º 49479 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "174", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "175", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49479/1969", art := "673", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "183", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 49479/1969", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- Decreto 49480/1969: Decreto n.º 49480 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102169 : Act := { key := "Decreto 49480/1969", title := "Decreto n.º 49480 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49480/1969", art := "162", sub := "n4", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "164", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "976", sub := "n2", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "977", sub := "n2", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "54", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "56", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "154", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "324", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "786", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "787", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "788", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "789", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "817", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "819", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "860", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "861", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "872", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "264", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49480/1969", art := "206", sub := "", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "146", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "313", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "30", sub := "n2", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "53", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "22", sub := "n3", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "782", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "855", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "324", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "331", sub := "n1", ctx := "decreto" }, { act := "Decreto 49480/1969", art := "332", sub := "n4", ctx := "decreto" }] }
] }

/-- Decreto 49481/1969: Decreto n.º 49481 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102170 : Act := { key := "Decreto 49481/1969", title := "Decreto n.º 49481 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- Decreto 49482/1969: Decreto n.º 49482 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102171 : Act := { key := "Decreto 49482/1969", title := "Decreto n.º 49482 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49482/1969", art := "112", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49482/1969", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49482/1969", art := "272", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49482/1969", art := "33", sub := "n2", ctx := "decreto" }] }
] }

/-- DL 49484/1969: Decreto-Lei n.º 49484 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102172 : Act := { key := "DL 49484/1969", title := "Decreto-Lei n.º 49484 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- Decreto 49485/1969: Decreto n.º 49485 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102173 : Act := { key := "Decreto 49485/1969", title := "Decreto n.º 49485 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49485/1969", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49485/1969", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 49486/1969: Decreto n.º 49486 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102174 : Act := { key := "Decreto 49486/1969", title := "Decreto n.º 49486 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- Decreto 49487/1969: Decreto n.º 49487 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102175 : Act := { key := "Decreto 49487/1969", title := "Decreto n.º 49487 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49487/1969", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 49487/1969", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 49487/1969", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 49487/1969", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- DL 49488/1969: Decreto-Lei n.º 49488 - Diário do Governo n.º 303/1969, Série I de 1969-12-30. -/
def a102178 : Act := { key := "DL 49488/1969", title := "Decreto-Lei n.º 49488 - Diário do Governo n.º 303/1969, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- Decreto 49489/1969: Decreto n.º 49489 - Diário do Governo n.º 303/1969, 1º Suplemento, Série I de 1969-12-30. -/
def a102179 : Act := { key := "Decreto 49489/1969", title := "Decreto n.º 49489 - Diário do Governo n.º 303/1969, 1º Suplemento, Série I de 1969-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 43763/1961", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 48811/1968", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 43555/1961", art := "4", sub := "", ctx := "" }, { act := "DL 47084/1966", art := "7", sub := "", ctx := "" }, { act := "DL 47084/1966", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49489/1969", art := "186", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1969-12-30", refs := [{ act := "DL 47331/1966", art := "35", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49489/1969", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1969-12-30", refs := [{ act := "Decreto 49489/1969", art := "78", sub := "", ctx := "decreto" }, { act := "Decreto 49489/1969", art := "327", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1969-12-30", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1969-12-30", refs := [] }
] }

/-- DL 49501/1969: Decreto-Lei n.º 49501 - Diário do Governo n.º 304/1969, Série I de 1969-12-31. -/
def a102182 : Act := { key := "DL 49501/1969", title := "Decreto-Lei n.º 49501 - Diário do Governo n.º 304/1969, Série I de 1969-12-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1969-12-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1969-12-31", refs := [{ act := "DL 49501/1969", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1969-12-31", refs := [] }
] }

end PtLaw.Acts