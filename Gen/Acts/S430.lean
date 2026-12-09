import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DRR 24/1983/A: Decreto Regulamentar Regional n.º 24/83/A - Diário da República n.º 125/1983, Série I de 1983-05-31. -/
def a149120 : Act := { key := "DRR 24/1983/A", title := "Decreto Regulamentar Regional n.º 24/83/A - Diário da República n.º 125/1983, Série I de 1983-05-31.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-05-31", refs := [] }
] }

/-- DL 235/1983: Decreto-Lei n.º 235/83 - Diário da República n.º 125/1983, Série I de 1983-05-31. -/
def a149121 : Act := { key := "DL 235/1983", title := "Decreto-Lei n.º 235/83 - Diário da República n.º 125/1983, Série I de 1983-05-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-05-31", refs := [{ act := "DL 235/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "1-O", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "2-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "3-C", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "4-E", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "5-C", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "6-C", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "7-C", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "8-G", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "9-V", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "10-V", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "11-V", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "12-V", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "13-G", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "14-P", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "15-P", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "16-I", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "17-G", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "18-V", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "19-V", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "20-Z", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "21-R", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "22-Q", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "23-D", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "24-P", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "25-C", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "26-Z", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "27-Q", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "28-Z", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "29-Q", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "30-D", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "31-C", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "32-V", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "33-G", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "34-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "35-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "36-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "37-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "38-E", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "39-A", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "40-G", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "41-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "42-F", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "43-F", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "44-A", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "45-A", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "46-G", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "47-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "48-A", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "49-G", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "50-S", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "51-C", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "52-F", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "53-F", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "54-F", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "55-A", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "56-A", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "57-A", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "58-P", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "59-A", status := .inForce, vigor := "1983-05-31", refs := [{ act := "DL 235/1983", art := "1", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "2", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "3", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "4", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "5", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "6", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "7", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "9", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "10", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "12", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "8", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "11", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "13", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "14", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "15", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "16", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "17", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "18", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "19", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "20", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "21", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "22", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "23", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "24", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "25", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "26", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "27", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "28", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "29", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "30", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "32", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "31", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "33", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "34", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "35", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "37", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "36", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "38", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "39", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "40", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "41", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "42", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "43", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "44", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "45", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "46", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "47", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "48", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "49", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "50", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "51", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "52", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "53", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "54", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "55", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "56", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "57", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "58", sub := "", ctx := "decreto" }, { act := "DL 235/1983", art := "59", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 634/1983: Portaria n.º 634/83 - Diário da República n.º 125/1983, Série I de 1983-05-31. -/
def a149140 : Act := { key := "Portaria 634/1983", title := "Portaria n.º 634/83 - Diário da República n.º 125/1983, Série I de 1983-05-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-05-31", refs := [{ act := "Portaria 634/1983", art := "10", sub := "a", ctx := "decreto" }, { act := "Portaria 634/1983", art := "10", sub := "b", ctx := "decreto" }, { act := "Portaria 634/1983", art := "10", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-05-31", refs := [{ act := "Portaria 634/1983", art := "26", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-05-31", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-05-31", refs := [] }
] }

/-- Decreto 38/1983: DECRETO n.º 38/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126, de 01.06.1983, Pág. 2040 -/
def a149172 : Act := { key := "Decreto 38/1983", title := "DECRETO n.º 38/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126, de 01.06.1983, Pág. 2040", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 38/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 38/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 38/1983", art := "3", sub := "n1", ctx := "decreto" }, { act := "Decreto 38/1983", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 38/1983", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 38-A/1983: DECRETO n.º 38-A/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126-2ºSupl, de 01.06.1983, Pág. 2040-(39) -/
def a149173 : Act := { key := "Decreto 38-A/1983", title := "DECRETO n.º 38-A/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126-2ºSupl, de 01.06.1983, Pág. 2040-(39)", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 38-A/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 38-A/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 38-A/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] }
] }

/-- Decreto 38-B/1983: DECRETO n.º 38-B/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126-2ºSupl, de 01.06.1983, Pág. 2040-(41) -/
def a149174 : Act := { key := "Decreto 38-B/1983", title := "DECRETO n.º 38-B/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126-2ºSupl, de 01.06.1983, Pág. 2040-(41)", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 38-B/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] }
] }

/-- DL 235-A/1983: Decreto-Lei n.º 235-A/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149175 : Act := { key := "DL 235-A/1983", title := "Decreto-Lei n.º 235-A/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 555/1973", art := "4", sub := "", ctx := "" }, { act := "DL 555/1973", art := "5", sub := "", ctx := "" }, { act := "DL 555/1973", art := "8", sub := "", ctx := "" }, { act := "DL 555/1973", art := "10", sub := "", ctx := "" }, { act := "DL 555/1973", art := "15", sub := "", ctx := "" }, { act := "DL 555/1973", art := "19", sub := "", ctx := "" }, { act := "DL 555/1973", art := "20", sub := "", ctx := "" }, { act := "DL 555/1973", art := "25", sub := "", ctx := "" }, { act := "DL 555/1973", art := "63", sub := "", ctx := "" }] }
] }

/-- DL 235-B/1983: Decreto-Lei n.º 235-B/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149176 : Act := { key := "DL 235-B/1983", title := "Decreto-Lei n.º 235-B/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 235-B/1983", art := "7", sub := "", ctx := "decreto" }, { act := "DL 235-B/1983", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 235-B/1983", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 235-B/1983", art := "11", sub := "", ctx := "decreto" }] }
] }

/-- DL 235-D/1983: Decreto-Lei n.º 235-D/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149177 : Act := { key := "DL 235-D/1983", title := "Decreto-Lei n.º 235-D/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 43/1976", art := "1", sub := "", ctx := "" }, { act := "DL 235-D/1983", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 235-D/1983", art := "1", sub := "n6", ctx := "decreto" }, { act := "DL 235-D/1983", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 235-D/1983", art := "5", sub := "n2", ctx := "" }, { act := "DL 235-D/1983", art := "1", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-01", refs := [] }
] }

/-- DL 235-C/1983: Decreto-Lei n.º 235-C/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149178 : Act := { key := "DL 235-C/1983", title := "Decreto-Lei n.º 235-C/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 235-C/1983", art := "4", sub := "", ctx := "decreto" }, { act := "DL 235-C/1983", art := "2", sub := "", ctx := "" }, { act := "DL 235-C/1983", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 235-C/1983", art := "2", sub := "a", ctx := "decreto" }] }
] }

/-- DL 235-E/1983: Decreto-Lei n.º 235-E/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149179 : Act := { key := "DL 235-E/1983", title := "Decreto-Lei n.º 235-E/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 47344/1966", art := "693", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 344/1978", art := "7", sub := "", ctx := "" }, { act := "DL 344/1978", art := "5", sub := "n4", ctx := "" }] }
] }

/-- DL 235-F/1983: Decreto-Lei n.º 235-F/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149180 : Act := { key := "DL 235-F/1983", title := "Decreto-Lei n.º 235-F/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-06-01", refs := [] }
] }

/-- DL 235-G/1983: Decreto-Lei n.º 235-G/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149181 : Act := { key := "DL 235-G/1983", title := "Decreto-Lei n.º 235-G/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "26-A", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-01", refs := [] }
] }

/-- DL 235-H/1983: Decreto-Lei n.º 235-H/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149182 : Act := { key := "DL 235-H/1983", title := "Decreto-Lei n.º 235-H/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1983-06-01", refs := [] }
] }

/-- DR 44-B/1983: DECRETO REGULAMENTAR n.º 44-B/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126-Supl, de 01.06.1983, Pág. 2040-(1) -/
def a149183 : Act := { key := "DR 44-B/1983", title := "DECRETO REGULAMENTAR n.º 44-B/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 126-Supl, de 01.06.1983, Pág. 2040-(1)", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1983-06-01", refs := [] }
] }

/-- Portaria 642/1983: Portaria n.º 642/83 - Diário da República n.º 126/1983, Série I de 1983-06-01. -/
def a149190 : Act := { key := "Portaria 642/1983", title := "Portaria n.º 642/83 - Diário da República n.º 126/1983, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 200/1981", art := "1", sub := "", ctx := "" }, { act := "DL 200/1981", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 360/1971", art := "55", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Portaria 642/1983", art := "48", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Portaria 642/1983", art := "51", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 44307/1962", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1983-06-01", refs := [{ act := "DL 200/1981", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Portaria 642/1983", art := "72", sub := "", ctx := "decreto" }, { act := "Portaria 642/1983", art := "67", sub := "", ctx := "decreto" }, { act := "Portaria 642/1983", art := "68", sub := "n2", ctx := "decreto" }, { act := "Portaria 642/1983", art := "69", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto 360/1971", art := "73", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Portaria 642/1983", art := "53", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1983-06-01", refs := [] }
] }

/-- Decreto do Governo 38/1983: Decreto do Governo n.º 38/83 - Diário da República n.º 126/1983, Série I de 1983-06-01. -/
def a149192 : Act := { key := "Decreto do Governo 38/1983", title := "Decreto do Governo n.º 38/83 - Diário da República n.º 126/1983, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto do Governo 38/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto do Governo 38/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 38/1983", art := "3", sub := "n1", ctx := "decreto" }, { act := "Decreto do Governo 38/1983", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto do Governo 38/1983", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto do Governo 38-A/1983: Decreto do Governo n.º 38-A/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149193 : Act := { key := "Decreto do Governo 38-A/1983", title := "Decreto do Governo n.º 38-A/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto do Governo 38-A/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto do Governo 38-A/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 38-A/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] }
] }

/-- Decreto do Governo 38-B/1983: Decreto do Governo n.º 38-B/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01. -/
def a149194 : Act := { key := "Decreto do Governo 38-B/1983", title := "Decreto do Governo n.º 38-B/83 - Diário da República n.º 126/1983, 2º Suplemento, Série I de 1983-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-01", refs := [{ act := "Decreto do Governo 38-B/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-01", refs := [] }
] }

/-- DRR 25/1983/A: DECRETO REGULAMENTAR REGIONAL n.º 25/83/A - DIARIO DA REPUBLICA - 1.ª SERIE, Nº [127], de 03.06.1983 -/
def a149195 : Act := { key := "DRR 25/1983/A", title := "DECRETO REGULAMENTAR REGIONAL n.º 25/83/A - DIARIO DA REPUBLICA - 1.ª SERIE, Nº [127], de 03.06.1983", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-03", refs := [] }
] }

/-- Portaria 643/1983: Portaria n.º 643/83 - Diário da República n.º 127/1983, Série I de 1983-06-03. -/
def a149196 : Act := { key := "Portaria 643/1983", title := "Portaria n.º 643/83 - Diário da República n.º 127/1983, Série I de 1983-06-03.", articles := [
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-03", refs := [] }
] }

/-- DRR 25/1983: Decreto Regulamentar Regional n.º 25/83 - Diário da República n.º 127/1983, Série I de 1983-06-03. -/
def a149198 : Act := { key := "DRR 25/1983", title := "Decreto Regulamentar Regional n.º 25/83 - Diário da República n.º 127/1983, Série I de 1983-06-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-03", refs := [{ act := "DRR 17/1981/A", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-03", refs := [{ act := "DRR 45/1980/A", art := "3", sub := "", ctx := "" }, { act := "DRR 25/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-03", refs := [{ act := "DRR 45/1980/A", art := "3", sub := "n1", ctx := "" }, { act := "DRR 11/1980/A", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-03", refs := [] }
] }

/-- DL 236/1983: Decreto-Lei n.º 236/83 - Diário da República n.º 128/1983, Série I de 1983-06-04. -/
def a149199 : Act := { key := "DL 236/1983", title := "Decreto-Lei n.º 236/83 - Diário da República n.º 128/1983, Série I de 1983-06-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-04", refs := [{ act := "DL 20-A/1982", art := "10", sub := "", ctx := "" }, { act := "DL 20-A/1982", art := "11", sub := "", ctx := "" }, { act := "DL 20-A/1982", art := "12", sub := "", ctx := "" }, { act := "DL 236/1983", art := "3", sub := "a", ctx := "decreto" }, { act := "DL 236/1983", art := "3", sub := "b", ctx := "decreto" }, { act := "DL 236/1983", art := "3", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-04", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-04", refs := [{ act := "DL 20-A/1982", art := "10", sub := "", ctx := "" }, { act := "DL 20-A/1982", art := "11", sub := "", ctx := "" }, { act := "DL 20-A/1982", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-04", refs := [] },
    { ctx := "decreto", label := "23-O", status := .inForce, vigor := "1983-06-04", refs := [{ act := "DL 236/1983", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-06-04", refs := [] },
    { ctx := "decreto", label := "33-E", status := .inForce, vigor := "1983-06-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-04", refs := [] }
] }

/-- DR 45-A/1983: Decreto Regulamentar n.º 45-A/83 - Diário da República n.º 129/1983, 2º Suplemento, Série I de 1983-06-06. -/
def a149202 : Act := { key := "DR 45-A/1983", title := "Decreto Regulamentar n.º 45-A/83 - Diário da República n.º 129/1983, 2º Suplemento, Série I de 1983-06-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-06", refs := [{ act := "DL 165/1982", art := "10", sub := "n1", ctx := "" }, { act := "DL 165/1982", art := "10", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-06-06", refs := [{ act := "DL 267/1977", art := "8", sub := "", ctx := "" }, { act := "DL 267/1977", art := "9", sub := "", ctx := "" }, { act := "DL 165/1982", art := "19", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-06-06", refs := [{ act := "DR 45-A/1983", art := "10", sub := "", ctx := "decreto" }] }
] }

/-- DL 236-A/1983: Decreto-Lei n.º 236-A/83 - Diário da República n.º 129/1983, 1º Suplemento, Série I de 1983-06-06. -/
def a149203 : Act := { key := "DL 236-A/1983", title := "Decreto-Lei n.º 236-A/83 - Diário da República n.º 129/1983, 1º Suplemento, Série I de 1983-06-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-06", refs := [{ act := "Lei 2/1983", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-06", refs := [] }
] }

/-- DR 45/1983: Decreto Regulamentar n.º 45/83 - Diário da República n.º 129/1983, Série I de 1983-06-06. -/
def a149204 : Act := { key := "DR 45/1983", title := "Decreto Regulamentar n.º 45/83 - Diário da República n.º 129/1983, Série I de 1983-06-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-06-06", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1983-06-06", refs := [{ act := "DL 132/1980", art := "40", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-06-06", refs := [] }
] }

/-- DL 237/1983: Decreto-Lei n.º 237/83 - Diário da República n.º 131/1983, Série I de 1983-06-08. -/
def a149230 : Act := { key := "DL 237/1983", title := "Decreto-Lei n.º 237/83 - Diário da República n.º 131/1983, Série I de 1983-06-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-08", refs := [{ act := "DL 237/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-08", refs := [{ act := "DL 794/1976", art := "28", sub := "", ctx := "" }] }
] }

/-- DL 237-A/1983: Decreto-Lei n.º 237-A/83 - Diário da República n.º 131/1983, 1º Suplemento, Série I de 1983-06-08. -/
def a149231 : Act := { key := "DL 237-A/1983", title := "Decreto-Lei n.º 237-A/83 - Diário da República n.º 131/1983, 1º Suplemento, Série I de 1983-06-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-08", refs := [] }
] }

/-- DR 46/1983: Decreto Regulamentar n.º 46/83 - Diário da República n.º 131/1983, Série I de 1983-06-08. -/
def a149232 : Act := { key := "DR 46/1983", title := "Decreto Regulamentar n.º 46/83 - Diário da República n.º 131/1983, Série I de 1983-06-08.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1983-06-08", refs := [] }
] }

/-- DR 46-A/1983: Decreto Regulamentar n.º 46-A/83 - Diário da República n.º 131/1983, 1º Suplemento, Série I de 1983-06-08. -/
def a149233 : Act := { key := "DR 46-A/1983", title := "Decreto Regulamentar n.º 46-A/83 - Diário da República n.º 131/1983, 1º Suplemento, Série I de 1983-06-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-08", refs := [{ act := "DL 293/1982", art := "10", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-08", refs := [{ act := "DR 46-A/1983", art := "2", sub := "a", ctx := "decreto" }, { act := "DR 46-A/1983", art := "2", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-08", refs := [{ act := "DR 46-A/1983", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1983-06-08", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1983-06-08", refs := [{ act := "DR 46-A/1983", art := "40", sub := "n1", ctx := "decreto" }] }
] }

/-- Portaria 669-A/1983: Portaria n.º 669-A/83 - Diário da República n.º 131/1983, 1º Suplemento, Série I de 1983-06-08. -/
def a149235 : Act := { key := "Portaria 669-A/1983", title := "Portaria n.º 669-A/83 - Diário da República n.º 131/1983, 1º Suplemento, Série I de 1983-06-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-08", refs := [{ act := "Portaria 669-A/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Portaria 669-A/1983", art := "4", sub := "e", ctx := "" }, { act := "Portaria 669-A/1983", art := "27", sub := "", ctx := "decreto" }, { act := "Portaria 669-A/1983", art := "26", sub := "", ctx := "decreto" }, { act := "Portaria 669-A/1983", art := "29", sub := "", ctx := "decreto" }] }
] }

/-- DL 238/1983: Decreto-Lei n.º 238/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149247 : Act := { key := "DL 238/1983", title := "Decreto-Lei n.º 238/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1983-06-09", refs := [] }
] }

/-- DL 239/1983: Decreto-Lei n.º 239/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149248 : Act := { key := "DL 239/1983", title := "Decreto-Lei n.º 239/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-09", refs := [] }
] }

/-- DL 240/1983: Decreto-Lei n.º 240/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149249 : Act := { key := "DL 240/1983", title := "Decreto-Lei n.º 240/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-09", refs := [{ act := "DL 240/1983", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-09", refs := [{ act := "DL 240/1983", art := "7", sub := "", ctx := "decreto" }] }
] }

/-- DL 241/1983: Decreto-Lei n.º 241/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149250 : Act := { key := "DL 241/1983", title := "Decreto-Lei n.º 241/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-09", refs := [{ act := "DL 241/1983", art := "1", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-09", refs := [{ act := "DL 241/1983", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-09", refs := [{ act := "DL 241/1983", art := "1", sub := "", ctx := "" }, { act := "DL 241/1983", art := "2", sub := "", ctx := "" }] }
] }

/-- DL 244/1983: Decreto-Lei n.º 244/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149251 : Act := { key := "DL 244/1983", title := "Decreto-Lei n.º 244/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-06-09", refs := [] }
] }

/-- DL 245/1983: Decreto-Lei n.º 245/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149252 : Act := { key := "DL 245/1983", title := "Decreto-Lei n.º 245/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1983-06-09", refs := [] }
] }

/-- DL 246/1983: Decreto-Lei n.º 246/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149253 : Act := { key := "DL 246/1983", title := "Decreto-Lei n.º 246/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-06-09", refs := [] }
] }

/-- DL 247/1983: Decreto-Lei n.º 247/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149254 : Act := { key := "DL 247/1983", title := "Decreto-Lei n.º 247/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-09", refs := [] }
] }

/-- Portaria 670/1983: Portaria n.º 670/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149259 : Act := { key := "Portaria 670/1983", title := "Portaria n.º 670/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "131", status := .inForce, vigor := "1983-06-09", refs := [] }
] }

/-- Portaria 672/1983: Portaria n.º 672/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149260 : Act := { key := "Portaria 672/1983", title := "Portaria n.º 672/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-09", refs := [{ act := "Portaria 672/1983", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-09", refs := [{ act := "Portaria 672/1983", art := "8", sub := "", ctx := "decreto" }, { act := "Portaria 672/1983", art := "11", sub := "g", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-06-09", refs := [{ act := "Portaria 672/1983", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-06-09", refs := [] }
] }

/-- DL 243/1983: Decreto-Lei n.º 243/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149261 : Act := { key := "DL 243/1983", title := "Decreto-Lei n.º 243/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-09", refs := [{ act := "DL 243/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-09", refs := [] }
] }

/-- DL 248/1983: Decreto-Lei n.º 248/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149262 : Act := { key := "DL 248/1983", title := "Decreto-Lei n.º 248/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-09", refs := [{ act := "DL 248/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-09", refs := [] }
] }

/-- DL 242/1983: Decreto-Lei n.º 242/83 - Diário da República n.º 132/1983, Série I de 1983-06-09. -/
def a149263 : Act := { key := "DL 242/1983", title := "Decreto-Lei n.º 242/83 - Diário da República n.º 132/1983, Série I de 1983-06-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-09", refs := [] }
] }

/-- DL 249/1983: Decreto-Lei n.º 249/83 - Diário da República n.º 133/1983, Série I de 1983-06-11. -/
def a149265 : Act := { key := "DL 249/1983", title := "Decreto-Lei n.º 249/83 - Diário da República n.º 133/1983, Série I de 1983-06-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-11", refs := [{ act := "DL 249/1983", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-11", refs := [] }
] }

/-- DL 250/1983: Decreto-Lei n.º 250/83 - Diário da República n.º 133/1983, Série I de 1983-06-11. -/
def a149266 : Act := { key := "DL 250/1983", title := "Decreto-Lei n.º 250/83 - Diário da República n.º 133/1983, Série I de 1983-06-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-11", refs := [] }
] }

/-- DL 251/1983: Decreto-Lei n.º 251/83 - Diário da República n.º 133/1983, Série I de 1983-06-11. -/
def a149267 : Act := { key := "DL 251/1983", title := "Decreto-Lei n.º 251/83 - Diário da República n.º 133/1983, Série I de 1983-06-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "60", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "61", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "63", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "65", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "66", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "67", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "68", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "69", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "70", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "71", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "72", status := .revoked, vigor := "1983-06-11", refs := [] }
] }

/-- DL 252/1983: Decreto-Lei n.º 252/83 - Diário da República n.º 133/1983, Série I de 1983-06-11. -/
def a149268 : Act := { key := "DL 252/1983", title := "Decreto-Lei n.º 252/83 - Diário da República n.º 133/1983, Série I de 1983-06-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-11", refs := [] }
] }

/-- DR 47/1983: Decreto Regulamentar n.º 47/83 - Diário da República n.º 133/1983, Série I de 1983-06-11. -/
def a149269 : Act := { key := "DR 47/1983", title := "Decreto Regulamentar n.º 47/83 - Diário da República n.º 133/1983, Série I de 1983-06-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1983-06-11", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1983-06-11", refs := [] }
] }

/-- DR 48/1983: Decreto Regulamentar n.º 48/83 - Diário da República n.º 134/1983, Série I de 1983-06-14. -/
def a149273 : Act := { key := "DR 48/1983", title := "Decreto Regulamentar n.º 48/83 - Diário da República n.º 134/1983, Série I de 1983-06-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-14", refs := [{ act := "DR 48/1983", art := "1", sub := "", ctx := "decreto" }, { act := "DR 48/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-06-14", refs := [{ act := "DR 48/1983", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-06-14", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-06-14", refs := [] }
] }

/-- DL 253/1983: Decreto-Lei n.º 253/83 - Diário da República n.º 135/1983, Série I de 1983-06-15. -/
def a149278 : Act := { key := "DL 253/1983", title := "Decreto-Lei n.º 253/83 - Diário da República n.º 135/1983, Série I de 1983-06-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-15", refs := [{ act := "DL 8/1983", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-15", refs := [] }
] }

/-- DL 254/1983: Decreto-Lei n.º 254/83 - Diário da República n.º 135/1983, Série I de 1983-06-15. -/
def a149279 : Act := { key := "DL 254/1983", title := "Decreto-Lei n.º 254/83 - Diário da República n.º 135/1983, Série I de 1983-06-15.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-15", refs := [] }
] }

/-- DL 255/1983: Decreto-Lei n.º 255/83 - Diário da República n.º 135/1983, Série I de 1983-06-15. -/
def a149280 : Act := { key := "DL 255/1983", title := "Decreto-Lei n.º 255/83 - Diário da República n.º 135/1983, Série I de 1983-06-15.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-15", refs := [] }
] }

/-- DL 256/1983: Decreto-Lei n.º 256/83 - Diário da República n.º 135/1983, Série I de 1983-06-15. -/
def a149281 : Act := { key := "DL 256/1983", title := "Decreto-Lei n.º 256/83 - Diário da República n.º 135/1983, Série I de 1983-06-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-15", refs := [{ act := "DL 310/1982", art := "42", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-15", refs := [] }
] }

/-- DL 257/1983: Decreto-Lei n.º 257/83 - Diário da República n.º 135/1983, Série I de 1983-06-15. -/
def a149282 : Act := { key := "DL 257/1983", title := "Decreto-Lei n.º 257/83 - Diário da República n.º 135/1983, Série I de 1983-06-15.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-06-15", refs := [] }
] }

/-- DL 258/1983: Decreto-Lei n.º 258/83 - Diário da República n.º 135/1983, Série I de 1983-06-15. -/
def a149283 : Act := { key := "DL 258/1983", title := "Decreto-Lei n.º 258/83 - Diário da República n.º 135/1983, Série I de 1983-06-15.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1983-06-15", refs := [] }
] }

/-- DL 259/1983: Decreto-Lei n.º 259/83 - Diário da República n.º 135/1983, Série I de 1983-06-15. -/
def a149284 : Act := { key := "DL 259/1983", title := "Decreto-Lei n.º 259/83 - Diário da República n.º 135/1983, Série I de 1983-06-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-15", refs := [{ act := "DL 498/1972", art := "83", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-15", refs := [] }
] }

/-- DL 260/1983: Decreto-Lei n.º 260/83 - Diário da República n.º 136/1983, Série I de 1983-06-16. -/
def a149289 : Act := { key := "DL 260/1983", title := "Decreto-Lei n.º 260/83 - Diário da República n.º 136/1983, Série I de 1983-06-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-16", refs := [] }
] }

/-- DL 261/1983: Decreto-Lei n.º 261/83 - Diário da República n.º 136/1983, Série I de 1983-06-16. -/
def a149290 : Act := { key := "DL 261/1983", title := "Decreto-Lei n.º 261/83 - Diário da República n.º 136/1983, Série I de 1983-06-16.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-06-16", refs := [] }
] }

/-- DL 262/1983: Decreto-Lei n.º 262/83 - Diário da República n.º 136/1983, Série I de 1983-06-16. -/
def a149291 : Act := { key := "DL 262/1983", title := "Decreto-Lei n.º 262/83 - Diário da República n.º 136/1983, Série I de 1983-06-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1983-06-16", refs := [{ act := "DL 47344/1966", art := "559", sub := "", ctx := "" }, { act := "DL 47344/1966", art := "559-A", sub := "", ctx := "" }, { act := "DL 47344/1966", art := "1146", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-06-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-06-16", refs := [] }
] }

end PtLaw.Acts