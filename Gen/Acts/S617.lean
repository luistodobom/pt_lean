import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 36/1997: Decreto-Lei n.º 36/97 - Diário da República n.º 26/1997, Série I-A de 1997-01-31. -/
def a201700 : Act := { key := "DL 36/1997", title := "Decreto-Lei n.º 36/97 - Diário da República n.º 26/1997, Série I-A de 1997-01-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-01-31", refs := [{ act := "DL 131/1995", art := "5", sub := "", ctx := "" }, { act := "DL 131/1995", art := "6", sub := "", ctx := "" }, { act := "DL 131/1995", art := "10", sub := "", ctx := "" }, { act := "DL 131/1995", art := "11", sub := "", ctx := "" }, { act := "DL 131/1995", art := "13", sub := "", ctx := "" }, { act := "DL 131/1995", art := "14", sub := "", ctx := "" }, { act := "DL 131/1995", art := "15", sub := "", ctx := "" }, { act := "DL 131/1995", art := "17", sub := "", ctx := "" }, { act := "DL 131/1995", art := "18", sub := "", ctx := "" }, { act := "DL 131/1995", art := "19", sub := "", ctx := "" }, { act := "DL 131/1995", art := "20", sub := "", ctx := "" }, { act := "DL 131/1995", art := "34", sub := "", ctx := "" }, { act := "DL 131/1995", art := "45", sub := "", ctx := "" }, { act := "DL 131/1995", art := "52", sub := "", ctx := "" }, { act := "DL 131/1995", art := "53", sub := "", ctx := "" }, { act := "DL 131/1995", art := "54", sub := "", ctx := "" }, { act := "DL 131/1995", art := "56", sub := "", ctx := "" }, { act := "DL 131/1995", art := "59", sub := "", ctx := "" }, { act := "DL 131/1995", art := "63", sub := "", ctx := "" }, { act := "DL 131/1995", art := "64", sub := "", ctx := "" }, { act := "DL 131/1995", art := "68", sub := "", ctx := "" }, { act := "DL 131/1995", art := "69", sub := "", ctx := "" }, { act := "DL 131/1995", art := "75", sub := "", ctx := "" }, { act := "DL 131/1995", art := "77", sub := "", ctx := "" }, { act := "DL 131/1995", art := "79", sub := "", ctx := "" }, { act := "DL 131/1995", art := "80", sub := "", ctx := "" }, { act := "DL 131/1995", art := "81", sub := "", ctx := "" }, { act := "DL 131/1995", art := "82", sub := "", ctx := "" }, { act := "DL 131/1995", art := "84", sub := "", ctx := "" }, { act := "DL 131/1995", art := "85", sub := "", ctx := "" }, { act := "DL 131/1995", art := "92", sub := "", ctx := "" }, { act := "DL 131/1995", art := "98", sub := "", ctx := "" }, { act := "DL 131/1995", art := "101", sub := "", ctx := "" }, { act := "DL 131/1995", art := "102", sub := "", ctx := "" }, { act := "DL 131/1995", art := "103", sub := "", ctx := "" }, { act := "DL 131/1995", art := "107", sub := "", ctx := "" }, { act := "DL 131/1995", art := "111", sub := "", ctx := "" }, { act := "DL 131/1995", art := "122", sub := "", ctx := "" }, { act := "DL 131/1995", art := "123", sub := "", ctx := "" }, { act := "DL 131/1995", art := "126", sub := "", ctx := "" }, { act := "DL 131/1995", art := "133", sub := "", ctx := "" }, { act := "DL 131/1995", art := "140", sub := "", ctx := "" }, { act := "DL 131/1995", art := "154", sub := "", ctx := "" }, { act := "DL 131/1995", art := "155", sub := "", ctx := "" }, { act := "DL 131/1995", art := "163", sub := "", ctx := "" }, { act := "DL 131/1995", art := "177", sub := "", ctx := "" }, { act := "DL 131/1995", art := "179", sub := "", ctx := "" }, { act := "DL 131/1995", art := "181", sub := "", ctx := "" }, { act := "DL 131/1995", art := "186", sub := "", ctx := "" }, { act := "DL 131/1995", art := "187", sub := "", ctx := "" }, { act := "DL 131/1995", art := "190", sub := "", ctx := "" }, { act := "DL 131/1995", art := "192", sub := "", ctx := "" }, { act := "DL 131/1995", art := "200", sub := "", ctx := "" }, { act := "DL 131/1995", art := "201", sub := "", ctx := "" }, { act := "DL 131/1995", art := "209", sub := "", ctx := "" }, { act := "DL 131/1995", art := "212", sub := "", ctx := "" }, { act := "DL 131/1995", art := "213", sub := "", ctx := "" }, { act := "DL 131/1995", art := "218", sub := "", ctx := "" }, { act := "DL 131/1995", art := "219", sub := "", ctx := "" }, { act := "DL 131/1995", art := "233", sub := "", ctx := "" }, { act := "DL 131/1995", art := "235", sub := "", ctx := "" }, { act := "DL 131/1995", art := "258", sub := "", ctx := "" }, { act := "DL 131/1995", art := "259", sub := "", ctx := "" }, { act := "DL 131/1995", art := "260", sub := "", ctx := "" }, { act := "DL 131/1995", art := "270", sub := "", ctx := "" }, { act := "DL 131/1995", art := "271", sub := "", ctx := "" }, { act := "DL 131/1995", art := "275", sub := "", ctx := "" }, { act := "DL 131/1995", art := "286", sub := "", ctx := "" }, { act := "DL 131/1995", art := "298", sub := "", ctx := "" }, { act := "DL 131/1995", art := "305", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-01-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-01-31", refs := [{ act := "DL 131/1995", art := "101", sub := "", ctx := "" }, { act := "DL 131/1995", art := "91", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-01-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-01-31", refs := [{ act := "DL 131/1995", art := "10", sub := "", ctx := "" }, { act := "DL 131/1995", art := "2", sub := "", ctx := "" }, { act := "DL 131/1995", art := "187", sub := "", ctx := "" }, { act := "DL 131/1995", art := "5", sub := "", ctx := "" }, { act := "DL 131/1995", art := "200", sub := "", ctx := "" }, { act := "DL 249/1977", art := "2", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-01-31", refs := [{ act := "DL 131/1995", art := "192", sub := "n2", ctx := "" }] }
] }

/-- RCM 15/1997: Resolução do Conselho de Ministros n.º 15/97 - Diário da República n.º 27/1997, Série I-B de 1997-02-01. -/
def a201706 : Act := { key := "RCM 15/1997", title := "Resolução do Conselho de Ministros n.º 15/97 - Diário da República n.º 27/1997, Série I-B de 1997-02-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-01", refs := [{ act := "DL 69/1990", art := "24", sub := "", ctx := "" }, { act := "DL 69/1990", art := "25", sub := "", ctx := "" }, { act := "DL 100/1984", art := "53", sub := "n2/l", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-01", refs := [{ act := "DL 794/1976", art := "62", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "11", sub := "n2", ctx := "decreto" }, { act := "RCM 15/1997", art := "11", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "12", sub := "", ctx := "decreto" }, { act := "RCM 15/1997", art := "13", sub := "", ctx := "decreto" }, { act := "RCM 15/1997", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "31", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "31", sub := "", ctx := "decreto" }, { act := "RCM 15/1997", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "31", sub := "n6", ctx := "decreto" }, { act := "RCM 15/1997", art := "31", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1997-02-01", refs := [{ act := "DL 309/1987", art := "3", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1997-02-01", refs := [{ act := "DL 309/1987", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/h", ctx := "decreto" }] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/g", ctx := "decreto" }] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "40", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1997-02-01", refs := [{ act := "DL 448/1991", art := "15", sub := "", ctx := "" }, { act := "DL 448/1991", art := "16", sub := "", ctx := "" }, { act := "RCM 15/1997", art := "85", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1997-02-01", refs := [{ act := "RCM 15/1997", art := "31", sub := "n5/a", ctx := "decreto" }, { act := "RCM 15/1997", art := "31", sub := "n5/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1997-02-01", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1997-02-01", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }, { act := "DL 69/1990", art := "21", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1997-02-01", refs := [] }
] }

/-- Portaria 80/1997: Portaria n.º 80/97 - Diário da República n.º 28/1997, Série I-B de 1997-02-03. -/
def a201711 : Act := { key := "Portaria 80/1997", title := "Portaria n.º 80/97 - Diário da República n.º 28/1997, Série I-B de 1997-02-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-03", refs := [] }
] }

/-- DR 3/1997: Decreto Regulamentar n.º 3/97 - Diário da República n.º 28/1997, Série I-B de 1997-02-03. -/
def a201712 : Act := { key := "DR 3/1997", title := "Decreto Regulamentar n.º 3/97 - Diário da República n.º 28/1997, Série I-B de 1997-02-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-03", refs := [] }
] }

/-- DL 38/1997: Decreto-Lei n.º 38/97 - Diário da República n.º 29/1997, Série I-A de 1997-02-04. -/
def a201714 : Act := { key := "DL 38/1997", title := "Decreto-Lei n.º 38/97 - Diário da República n.º 29/1997, Série I-A de 1997-02-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-04", refs := [{ act := "DL 69-A/1987", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-04", refs := [] }
] }

/-- Portaria 87-A/1997: Portaria n.º 87-A/97 - Diário da República n.º 29/1997, 1º Suplemento, Série I-B de 1997-02-04. -/
def a201719 : Act := { key := "Portaria 87-A/1997", title := "Portaria n.º 87-A/97 - Diário da República n.º 29/1997, 1º Suplemento, Série I-B de 1997-02-04.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1997-02-04", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1997-02-04", refs := [{ act := "Portaria 87-A/1997", art := "5", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1997-02-04", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1997-02-04", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1997-02-04", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1997-02-04", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1997-02-04", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1997-02-04", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1997-02-04", refs := [{ act := "Portaria 87-A/1997", art := "17", sub := "n4", ctx := "anexo" }] }
] }

/-- DL 38-A/1997: Decreto-Lei n.º 38-A/97 - Diário da República n.º 30/1997, 1º Suplemento, Série I-A de 1997-02-05. -/
def a201725 : Act := { key := "DL 38-A/1997", title := "Decreto-Lei n.º 38-A/97 - Diário da República n.º 30/1997, 1º Suplemento, Série I-A de 1997-02-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-02-05", refs := [{ act := "DL 33/1995", art := "11", sub := "", ctx := "" }] }
] }

/-- RCM 16/1997: Resolução do Conselho de Ministros n.º 16/97 - Diário da República n.º 30/1997, Série I-B de 1997-02-05. -/
def a201726 : Act := { key := "RCM 16/1997", title := "Resolução do Conselho de Ministros n.º 16/97 - Diário da República n.º 30/1997, Série I-B de 1997-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-05", refs := [{ act := "DL 794/1976", art := "62", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "9", sub := "", ctx := "decreto" }, { act := "RCM 16/1997", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 16/1997", art := "4", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "9", sub := "n3", ctx := "decreto" }, { act := "RCM 16/1997", art := "9", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "10", sub := "n1", ctx := "decreto" }, { act := "RCM 16/1997", art := "10", sub := "n2", ctx := "decreto" }, { act := "RCM 16/1997", art := "10", sub := "n3", ctx := "decreto" }, { act := "RCM 16/1997", art := "10", sub := "n4", ctx := "decreto" }, { act := "RCM 16/1997", art := "10", sub := "n5", ctx := "decreto" }, { act := "RCM 16/1997", art := "10", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "30", sub := "", ctx := "decreto" }, { act := "RCM 16/1997", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "36", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "40", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "39", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "40", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "51", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1997-02-05", refs := [{ act := "DL 448/1991", art := "15", sub := "", ctx := "" }, { act := "DL 448/1991", art := "16", sub := "", ctx := "" }, { act := "RCM 16/1997", art := "85", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1997-02-05", refs := [{ act := "RCM 16/1997", art := "36", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1997-02-05", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1997-02-05", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }, { act := "DL 69/1990", art := "21", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1997-02-05", refs := [] }
] }

/-- DL 40/1997: Decreto-Lei n.º 40/97 - Diário da República n.º 31/1997, Série I-A de 1997-02-06. -/
def a201735 : Act := { key := "DL 40/1997", title := "Decreto-Lei n.º 40/97 - Diário da República n.º 31/1997, Série I-A de 1997-02-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-06", refs := [] }
] }

/-- DL 39/1997: Decreto-Lei n.º 39/97 - Diário da República n.º 31/1997, Série I-A de 1997-02-06. -/
def a201738 : Act := { key := "DL 39/1997", title := "Decreto-Lei n.º 39/97 - Diário da República n.º 31/1997, Série I-A de 1997-02-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DL 130/1993", art := "3", sub := "", ctx := "" }, { act := "DL 130/1993", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-06", refs := [] }
] }

/-- DL 41/1997: Decreto-Lei n.º 41/97 - Diário da República n.º 31/1997, Série I-A de 1997-02-06. -/
def a201739 : Act := { key := "DL 41/1997", title := "Decreto-Lei n.º 41/97 - Diário da República n.º 31/1997, Série I-A de 1997-02-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DL 41/1997", art := "1", sub := "", ctx := "decreto" }, { act := "DL 41/1997", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-06", refs := [] }
] }

/-- DRR 3-A/1997/M: Decreto Regulamentar Regional n.º 3-A/97/M - Diário da República n.º 31/1997, 1º Suplemento, Série I-B de 1997-02-06. -/
def a201742 : Act := { key := "DRR 3-A/1997/M", title := "Decreto Regulamentar Regional n.º 3-A/97/M - Diário da República n.º 31/1997, 1º Suplemento, Série I-B de 1997-02-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DRR 3-A/1997/M", art := "4", sub := "", ctx := "" }, { act := "DRR 3-A/1997/M", art := "5", sub := "", ctx := "" }, { act := "DRR 3-A/1997/M", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DLR 24-A/1996/M", art := "10", sub := "", ctx := "" }, { act := "DLR 24-A/1996/M", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DRR 27/1992/M", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DRR 3-A/1997/M", art := "16", sub := "", ctx := "decreto" }, { act := "DRR 3-A/1997/M", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DRR 27/1992/M", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-02-06", refs := [{ act := "DL 437/1991", art := "11", sub := "n3/c", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-02-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-02-06", refs := [] }
] }

/-- DL 42/1997: Decreto-Lei n.º 42/97 - Diário da República n.º 32/1997, Série I-A de 1997-02-07. -/
def a201765 : Act := { key := "DL 42/1997", title := "Decreto-Lei n.º 42/97 - Diário da República n.º 32/1997, Série I-A de 1997-02-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-02-07", refs := [{ act := "DL 42/1997", art := "8", sub := "", ctx := "" }] }
] }

/-- DL 43/1997: Decreto-Lei n.º 43/97 - Diário da República n.º 32/1997, Série I-A de 1997-02-07. -/
def a201766 : Act := { key := "DL 43/1997", title := "Decreto-Lei n.º 43/97 - Diário da República n.º 32/1997, Série I-A de 1997-02-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-07", refs := [] }
] }

/-- DRR 4/1997/M: Decreto Regulamentar Regional n.º 4/97/M - Diário da República n.º 32/1997, Série I-B de 1997-02-07. -/
def a201769 : Act := { key := "DRR 4/1997/M", title := "Decreto Regulamentar Regional n.º 4/97/M - Diário da República n.º 32/1997, Série I-B de 1997-02-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-07", refs := [{ act := "DRR 4/1997/M", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-02-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-02-07", refs := [{ act := "DRR 4/1997/M", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-02-07", refs := [] }
] }

/-- Lei 4/1997: Lei n.º 4/97 - Diário da República n.º 34/1997, Série I-A de 1997-02-10. -/
def a201777 : Act := { key := "Lei 4/1997", title := "Lei n.º 4/97 - Diário da República n.º 34/1997, Série I-A de 1997-02-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-10", refs := [{ act := "Lei 4/1997", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-10", refs := [] }
] }

/-- Lei 5/1997: Lei n.º 5/97 - Diário da República n.º 34/1997, Série I-A de 1997-02-10. -/
def a201778 : Act := { key := "Lei 5/1997", title := "Lei n.º 5/97 - Diário da República n.º 34/1997, Série I-A de 1997-02-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-02-10", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-02-10", refs := [{ act := "Lei 5/1997", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-02-10", refs := [{ act := "Lei 5/1997", art := "12", sub := "", ctx := "" }, { act := "Lei 5/1997", art := "16", sub := "n1", ctx := "" }, { act := "Lei 5/1997", art := "3", sub := "", ctx := "" }, { act := "Lei 5/1997", art := "18", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-02-10", refs := [] }
] }

/-- DRR 4-A/1997/M: Decreto Regulamentar Regional n.º 4-A/97/M - Diário da República n.º 36/1997, 1º Suplemento, Série I-B de 1997-02-12. -/
def a201791 : Act := { key := "DRR 4-A/1997/M", title := "Decreto Regulamentar Regional n.º 4-A/97/M - Diário da República n.º 36/1997, 1º Suplemento, Série I-B de 1997-02-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1997-02-12", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1997-02-12", refs := [] }
] }

/-- Decreto 9/1997: Decreto n.º 9/97 - Diário da República n.º 37/1997, Série I-B de 1997-02-13. -/
def a201795 : Act := { key := "Decreto 9/1997", title := "Decreto n.º 9/97 - Diário da República n.º 37/1997, Série I-B de 1997-02-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-13", refs := [] }
] }

/-- DL 43-A/1997: Decreto-Lei n.º 43-A/97 - Diário da República n.º 40/1997, 1º Suplemento, Série I-A de 1997-02-17. -/
def a201826 : Act := { key := "DL 43-A/1997", title := "Decreto-Lei n.º 43-A/97 - Diário da República n.º 40/1997, 1º Suplemento, Série I-A de 1997-02-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-17", refs := [] }
] }

/-- Decreto 11/1997: Decreto n.º 11/97 - Diário da República n.º 42/1997, Série I-B de 1997-02-19. -/
def a201833 : Act := { key := "Decreto 11/1997", title := "Decreto n.º 11/97 - Diário da República n.º 42/1997, Série I-B de 1997-02-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-19", refs := [] }
] }

/-- Decreto 10/1997: Decreto n.º 10/97 - Diário da República n.º 42/1997, Série I-A de 1997-02-19. -/
def a201835 : Act := { key := "Decreto 10/1997", title := "Decreto n.º 10/97 - Diário da República n.º 42/1997, Série I-A de 1997-02-19.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-02-19", refs := [{ act := "Decreto 10/1997", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-19", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-02-19", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-02-19", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1997-02-19", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1997-02-19", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1997-02-19", refs := [{ act := "Decreto 10/1997", art := "53", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "55", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "18", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "40", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1997-02-19", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1997-02-19", refs := [{ act := "Decreto 10/1997", art := "58", sub := "", ctx := "decreto" }, { act := "Decreto 10/1997", art := "20", sub := "", ctx := "decreto" }] }
] }

/-- DL 44/1997: Decreto-Lei n.º 44/97 - Diário da República n.º 43/1997, Série I-A de 1997-02-20. -/
def a201845 : Act := { key := "DL 44/1997", title := "Decreto-Lei n.º 44/97 - Diário da República n.º 43/1997, Série I-A de 1997-02-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-20", refs := [{ act := "DL 44/1997", art := "1", sub := "", ctx := "decreto" }, { act := "Lei 86/1989", art := "1", sub := "n3", ctx := "" }, { act := "DL 44/1997", art := "2", sub := "", ctx := "decreto" }, { act := "DL 44/1997", art := "3", sub := "", ctx := "decreto" }, { act := "DL 187/1995", art := "4", sub := "n2", ctx := "" }, { act := "DL 182/1995", art := "41", sub := "", ctx := "" }, { act := "DL 182/1995", art := "14", sub := "", ctx := "" }, { act := "DL 182/1995", art := "29", sub := "", ctx := "" }, { act := "DL 184/1995", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-20", refs := [{ act := "DL 183/1995", art := "50", sub := "n1/e", ctx := "" }, { act := "DL 183/1995", art := "50", sub := "n1/f", ctx := "" }, { act := "DL 183/1995", art := "50", sub := "n1/l", ctx := "" }, { act := "DL 183/1995", art := "50", sub := "n1/m", ctx := "" }, { act := "DL 184/1995", art := "50", sub := "n1/d", ctx := "" }, { act := "DL 184/1995", art := "50", sub := "n1/f", ctx := "" }, { act := "DL 184/1995", art := "50", sub := "n1/h", ctx := "" }, { act := "DL 184/1995", art := "50", sub := "n1/l", ctx := "" }, { act := "DL 184/1995", art := "50", sub := "n1/m", ctx := "" }, { act := "DL 185/1995", art := "25", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-02-20", refs := [{ act := "DL 187/1995", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-02-20", refs := [{ act := "DL 187/1995", art := "4", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-02-20", refs := [{ act := "DL 187/1995", art := "27", sub := "n3", ctx := "" }, { act := "DL 187/1995", art := "27", sub := "n4", ctx := "" }, { act := "DL 187/1995", art := "27", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-02-20", refs := [{ act := "DL 187/1995", art := "24", sub := "n1/c", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-02-20", refs := [{ act := "DL 187/1995", art := "32", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1997-02-20", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1997-02-20", refs := [] }
] }

/-- DR 4/1997: Decreto Regulamentar n.º 4/97 - Diário da República n.º 44/1997, Série I-B de 1997-02-21. -/
def a201862 : Act := { key := "DR 4/1997", title := "Decreto Regulamentar n.º 4/97 - Diário da República n.º 44/1997, Série I-B de 1997-02-21.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1997-02-21", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1997-02-21", refs := [] }
] }

/-- Portaria 131/1997: Portaria n.º 131/97 - Diário da República n.º 45/1997, Série I-B de 1997-02-22. -/
def a201879 : Act := { key := "Portaria 131/1997", title := "Portaria n.º 131/97 - Diário da República n.º 45/1997, Série I-B de 1997-02-22.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-22", refs := [] }
] }

/-- DL 46/1997: Decreto-Lei n.º 46/97 - Diário da República n.º 46/1997, Série I-A de 1997-02-24. -/
def a201880 : Act := { key := "DL 46/1997", title := "Decreto-Lei n.º 46/97 - Diário da República n.º 46/1997, Série I-A de 1997-02-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-02-24", refs := [{ act := "DL 51/1995", art := "5", sub := "", ctx := "" }] }
] }

/-- DL 45/1997: Decreto-Lei n.º 45/97 - Diário da República n.º 46/1997, Série I-A de 1997-02-24. -/
def a201881 : Act := { key := "DL 45/1997", title := "Decreto-Lei n.º 45/97 - Diário da República n.º 46/1997, Série I-A de 1997-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-24", refs := [] }
] }

/-- DRR 1/1997/A: Decreto Regulamentar Regional n.º 1/97/A - Diário da República n.º 47/1997, Série I-B de 1997-02-25. -/
def a201893 : Act := { key := "DRR 1/1997/A", title := "Decreto Regulamentar Regional n.º 1/97/A - Diário da República n.º 47/1997, Série I-B de 1997-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-25", refs := [] }
] }

/-- DL 47-A/1997: Decreto-Lei n.º 47-A/97 - Diário da República n.º 47/1997, 1º Suplemento, Série I-A de 1997-02-25. -/
def a201895 : Act := { key := "DL 47-A/1997", title := "Decreto-Lei n.º 47-A/97 - Diário da República n.º 47/1997, 1º Suplemento, Série I-A de 1997-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1997-02-25", refs := [] }
] }

/-- DL 47/1997: Decreto-Lei n.º 47/97 - Diário da República n.º 47/1997, Série I-A de 1997-02-25. -/
def a201897 : Act := { key := "DL 47/1997", title := "Decreto-Lei n.º 47/97 - Diário da República n.º 47/1997, Série I-A de 1997-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1997-02-25", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1997-02-25", refs := [] }
] }

/-- DRR 2/1997/A: Decreto Regulamentar Regional n.º 2/97/A - Diário da República n.º 48/1997, Série I-B de 1997-02-26. -/
def a201910 : Act := { key := "DRR 2/1997/A", title := "Decreto Regulamentar Regional n.º 2/97/A - Diário da República n.º 48/1997, Série I-B de 1997-02-26.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-26", refs := [] }
] }

/-- Decreto 12/1997: Decreto n.º 12/97 - Diário da República n.º 49/1997, Série I-B de 1997-02-27. -/
def a201916 : Act := { key := "Decreto 12/1997", title := "Decreto n.º 12/97 - Diário da República n.º 49/1997, Série I-B de 1997-02-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-27", refs := [{ act := "Decreto 12/1997", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-27", refs := [{ act := "DL 45986/1964", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-02-27", refs := [{ act := "Decreto 12/1997", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 13/1997: Decreto n.º 13/97 - Diário da República n.º 49/1997, Série I-B de 1997-02-27. -/
def a201917 : Act := { key := "Decreto 13/1997", title := "Decreto n.º 13/97 - Diário da República n.º 49/1997, Série I-B de 1997-02-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-02-27", refs := [{ act := "Decreto 13/1997", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-02-27", refs := [{ act := "DL 45986/1964", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-02-27", refs := [{ act := "Decreto 13/1997", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 48/1997: Decreto-Lei n.º 48/97 - Diário da República n.º 49/1997, Série I-A de 1997-02-27. -/
def a201919 : Act := { key := "DL 48/1997", title := "Decreto-Lei n.º 48/97 - Diário da República n.º 49/1997, Série I-A de 1997-02-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-02-27", refs := [] }
] }

/-- DLR 1-A/1997/A: Decreto Legislativo Regional n.º 1-A/97/A - Diário da República n.º 49/1997, 1º Suplemento, Série I-A de 1997-02-27. -/
def a201920 : Act := { key := "DLR 1-A/1997/A", title := "Decreto Legislativo Regional n.º 1-A/97/A - Diário da República n.º 49/1997, 1º Suplemento, Série I-A de 1997-02-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-27", refs := [] }
] }

/-- DL 49/1997: Decreto-Lei n.º 49/97 - Diário da República n.º 50/1997, Série I-A de 1997-02-28. -/
def a201934 : Act := { key := "DL 49/1997", title := "Decreto-Lei n.º 49/97 - Diário da República n.º 50/1997, Série I-A de 1997-02-28.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-28", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-28", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-28", refs := [] }
] }

/-- DL 50/1997: Decreto-Lei n.º 50/97 - Diário da República n.º 50/1997, Série I-A de 1997-02-28. -/
def a201935 : Act := { key := "DL 50/1997", title := "Decreto-Lei n.º 50/97 - Diário da República n.º 50/1997, Série I-A de 1997-02-28.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-02-28", refs := [] }
] }

/-- DRR 3/1997/A: Decreto Regulamentar Regional n.º 3/97/A - Diário da República n.º 50/1997, Série I-B de 1997-02-28. -/
def a201936 : Act := { key := "DRR 3/1997/A", title := "Decreto Regulamentar Regional n.º 3/97/A - Diário da República n.º 50/1997, Série I-B de 1997-02-28.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-02-28", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-02-28", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-02-28", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-02-28", refs := [] }
] }

/-- RAR 8/1997: Resolução da Assembleia da República n.º 8/97 - Diário da República n.º 50/1997, Série I-A de 1997-02-28. -/
def a201944 : Act := { key := "RAR 8/1997", title := "Resolução da Assembleia da República n.º 8/97 - Diário da República n.º 50/1997, Série I-A de 1997-02-28.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1997-02-28", refs := [{ act := "RAR 8/1997", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1997-02-28", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1997-02-28", refs := [] }
] }

/-- DL 51/1997: Decreto-Lei n.º 51/97 - Diário da República n.º 51/1997, Série I-A de 1997-03-01. -/
def a201955 : Act := { key := "DL 51/1997", title := "Decreto-Lei n.º 51/97 - Diário da República n.º 51/1997, Série I-A de 1997-03-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-01", refs := [{ act := "DL 51/1997", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-01", refs := [{ act := "DL 51/1997", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-03-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-03-01", refs := [{ act := "DL 51/1997", art := "6", sub := "", ctx := "decreto" }, { act := "DL 51/1997", art := "14", sub := "", ctx := "decreto" }] }
] }

/-- DL 53/1997: Decreto-Lei n.º 53/97 - Diário da República n.º 53/1997, Série I-A de 1997-03-04. -/
def a201977 : Act := { key := "DL 53/1997", title := "Decreto-Lei n.º 53/97 - Diário da República n.º 53/1997, Série I-A de 1997-03-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-04", refs := [{ act := "Lei 71/1988", art := "1", sub := "n2/e", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-04", refs := [{ act := "DL 53/1997", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1997-03-04", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1997-03-04", refs := [{ act := "DL 53/1997", art := "6", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1997-03-04", refs := [{ act := "DL 53/1997", art := "6", sub := "n5", ctx := "anexo" }, { act := "DL 53/1997", art := "6", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1997-03-04", refs := [{ act := "DL 53/1997", art := "8", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1997-03-04", refs := [] }
] }

/-- DL 53-A/1997: Decreto-Lei n.º 53-A/97 - Diário da República n.º 53/1997, 1º Suplemento, Série I-A de 1997-03-04. -/
def a201979 : Act := { key := "DL 53-A/1997", title := "Decreto-Lei n.º 53-A/97 - Diário da República n.º 53/1997, 1º Suplemento, Série I-A de 1997-03-04.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-03-04", refs := [] }
] }

/-- RAR 11/1997: Resolução da Assembleia da República n.º 11/97 - Diário da República n.º 53/1997, Série I-A de 1997-03-04. -/
def a201982 : Act := { key := "RAR 11/1997", title := "Resolução da Assembleia da República n.º 11/97 - Diário da República n.º 53/1997, Série I-A de 1997-03-04.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "6", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "9", sub := "", ctx := "anexo" }, { act := "RAR 11/1997", art := "10", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "12", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "33", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "32", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "43", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "44", sub := "", ctx := "anexo" }, { act := "RAR 11/1997", art := "45", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "58", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "59", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "60", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "61", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "62", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "63", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "64", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "65", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "66", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "67", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "68", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "33", sub := "n2", ctx := "anexo" }, { act := "RAR 11/1997", art := "33", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "69", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "70", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "71", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "72", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "73", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "74", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "75", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "76", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "77", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "78", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "79", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "80", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "81", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "78", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "82", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "83", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "84", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "85", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "86", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "87", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "82", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "88", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "75", sub := "a", ctx := "anexo" }, { act := "RAR 11/1997", art := "75", sub := "c", ctx := "anexo" }, { act := "RAR 11/1997", art := "75", sub := "d", ctx := "anexo" }, { act := "RAR 11/1997", art := "87", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "89", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "90", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "85", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "91", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "92", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "93", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "94", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "95", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "96", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "70", sub := "e", ctx := "anexo" }, { act := "RAR 11/1997", art := "33", sub := "n2", ctx := "anexo" }, { act := "RAR 11/1997", art := "33", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "97", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "98", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "96", sub := "l", ctx := "anexo" }, { act := "RAR 11/1997", art := "96", sub := "m", ctx := "anexo" }] },
    { ctx := "anexo", label := "99", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "100", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "101", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "102", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "103", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "104", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "105", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "106", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "107", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "108", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "109", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "121", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "110", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "111", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "110", sub := "n2", ctx := "anexo" }, { act := "RAR 11/1997", art := "106", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "112", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "110", sub := "", ctx := "anexo" }, { act := "RAR 11/1997", art := "111", sub := "a", ctx := "anexo" }] },
    { ctx := "anexo", label := "113", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "112", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "114", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "115", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "116", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "105", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "117", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "122", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "118", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "115", sub := "", ctx := "anexo" }, { act := "RAR 11/1997", art := "94", sub := "", ctx := "anexo" }, { act := "RAR 11/1997", art := "96", sub := "n1/a", ctx := "anexo" }, { act := "RAR 11/1997", art := "97", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "119", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "115", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "120", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "121", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "122", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "123", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "115", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "124", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "115", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "125", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "126", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "127", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "128", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "129", status := .inForce, vigor := "1997-03-04", refs := [{ act := "RAR 11/1997", art := "101", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "130", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "131", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "132", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "133", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "134", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "135", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "136", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "137", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "138", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "139", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "140", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "141", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "142", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "143", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "144", status := .inForce, vigor := "1997-03-04", refs := [] },
    { ctx := "anexo", label := "145", status := .inForce, vigor := "1997-03-04", refs := [] }
] }

/-- DL 54/1997: Decreto-Lei n.º 54/97 - Diário da República n.º 55/1997, Série I-A de 1997-03-06. -/
def a201990 : Act := { key := "DL 54/1997", title := "Decreto-Lei n.º 54/97 - Diário da República n.º 55/1997, Série I-A de 1997-03-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "1997-03-06", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "1997-03-06", refs := [] }
] }

/-- Decreto 14/1997: Decreto n.º 14/97 - Diário da República n.º 55/1997, Série I-B de 1997-03-06. -/
def a201991 : Act := { key := "Decreto 14/1997", title := "Decreto n.º 14/97 - Diário da República n.º 55/1997, Série I-B de 1997-03-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-06", refs := [] }
] }

/-- DL 55/1997: Decreto-Lei n.º 55/97 - Diário da República n.º 57/1997, Série I-A de 1997-03-08. -/
def a202017 : Act := { key := "DL 55/1997", title := "Decreto-Lei n.º 55/97 - Diário da República n.º 57/1997, Série I-A de 1997-03-08.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1997-03-08", refs := [] }
] }

/-- Lei 7/1997: Lei n.º 7/97 - Diário da República n.º 57/1997, Série I-A de 1997-03-08. -/
def a202018 : Act := { key := "Lei 7/1997", title := "Lei n.º 7/97 - Diário da República n.º 57/1997, Série I-A de 1997-03-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-08", refs := [{ act := "DL 15/1993", art := "39", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-08", refs := [] }
] }

/-- DRR 4/1997/A: Decreto Regulamentar Regional n.º 4/97/A - Diário da República n.º 59/1997, Série I-B de 1997-03-11. -/
def a202037 : Act := { key := "DRR 4/1997/A", title := "Decreto Regulamentar Regional n.º 4/97/A - Diário da República n.º 59/1997, Série I-B de 1997-03-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-11", refs := [{ act := "DRR 12/1990/A", art := "24", sub := "", ctx := "" }, { act := "DRR 12/1990/A", art := "28", sub := "", ctx := "" }, { act := "DRR 12/1990/A", art := "30", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-11", refs := [] }
] }

/-- DRR 5/1997/A: Decreto Regulamentar Regional n.º 5/97/A - Diário da República n.º 59/1997, Série I-B de 1997-03-11. -/
def a202038 : Act := { key := "DRR 5/1997/A", title := "Decreto Regulamentar Regional n.º 5/97/A - Diário da República n.º 59/1997, Série I-B de 1997-03-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-03-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-03-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1997-03-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1997-03-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1997-03-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1997-03-11", refs := [] }
] }

/-- Portaria 180/1997: Portaria n.º 180/97 - Diário da República n.º 60/1997, Série I-B de 1997-03-12. -/
def a202045 : Act := { key := "Portaria 180/1997", title := "Portaria n.º 180/97 - Diário da República n.º 60/1997, Série I-B de 1997-03-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-12", refs := [{ act := "DL 202-B/1986", art := "22", sub := "n3", ctx := "" }, { act := "DL 202-B/1986", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-12", refs := [{ act := "DL 202-B/1986", art := "21", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-12", refs := [{ act := "DL 202-B/1986", art := "9", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-03-12", refs := [{ act := "Portaria 180/1997", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-03-12", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-03-12", refs := [] }
] }

/-- DLR 2/1997/M: Decreto Legislativo Regional n.º 2/97/M - Diário da República n.º 61/1997, Série I-A de 1997-03-13. -/
def a202049 : Act := { key := "DLR 2/1997/M", title := "Decreto Legislativo Regional n.º 2/97/M - Diário da República n.º 61/1997, Série I-A de 1997-03-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "3", sub := "", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "22", sub := "d", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "22", sub := "f", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "8", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "8", sub := "a", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "8", sub := "b", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "19", sub := "n1/a", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "19", sub := "n1/b", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "27", sub := "", ctx := "" }, { act := "DLR 2/1997/M", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "12", sub := "a", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "13", sub := "c", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "14", sub := "n5/a", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "14", sub := "n5/b", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "14", sub := "n5/c", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "14", sub := "n5/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "22", sub := "", ctx := "" }, { act := "DLR 2/1997/M", art := "23", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "12", sub := "b", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "12", sub := "c", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "12", sub := "d", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "12", sub := "e", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "23", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "22", sub := "d", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "22", sub := "f", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "12", sub := "a", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "14", sub := "n5/e", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "32", sub := "n1", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "32", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DL 64/1989", art := "9", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1997-03-13", refs := [{ act := "DLR 2/1997/M", art := "8", sub := "a", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "8", sub := "b", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "19", sub := "", ctx := "decreto" }, { act := "DLR 2/1997/M", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1997-03-13", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1997-03-13", refs := [] }
] }

/-- DL 56/1997: Decreto-Lei n.º 56/97 - Diário da República n.º 62/1997, Série I-A de 1997-03-14. -/
def a202091 : Act := { key := "DL 56/1997", title := "Decreto-Lei n.º 56/97 - Diário da República n.º 62/1997, Série I-A de 1997-03-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 182/1995", art := "9", sub := "", ctx := "" }, { act := "DL 182/1995", art := "11", sub := "", ctx := "" }, { act := "DL 182/1995", art := "12", sub := "", ctx := "" }, { act := "DL 182/1995", art := "14", sub := "", ctx := "" }, { act := "DL 182/1995", art := "21", sub := "", ctx := "" }, { act := "DL 182/1995", art := "30", sub := "", ctx := "" }, { act := "DL 182/1995", art := "37", sub := "", ctx := "" }, { act := "DL 182/1995", art := "49", sub := "", ctx := "" }, { act := "DL 182/1995", art := "56", sub := "", ctx := "" }, { act := "DL 182/1995", art := "57", sub := "", ctx := "" }, { act := "DL 182/1995", art := "65", sub := "", ctx := "" }, { act := "DL 182/1995", art := "67", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 183/1995", art := "4", sub := "", ctx := "" }, { act := "DL 183/1995", art := "5", sub := "", ctx := "" }, { act := "DL 183/1995", art := "6", sub := "", ctx := "" }, { act := "DL 183/1995", art := "8", sub := "", ctx := "" }, { act := "DL 183/1995", art := "10", sub := "", ctx := "" }, { act := "DL 183/1995", art := "11", sub := "", ctx := "" }, { act := "DL 183/1995", art := "14", sub := "", ctx := "" }, { act := "DL 183/1995", art := "15", sub := "", ctx := "" }, { act := "DL 183/1995", art := "17", sub := "", ctx := "" }, { act := "DL 183/1995", art := "18", sub := "", ctx := "" }, { act := "DL 183/1995", art := "27", sub := "", ctx := "" }, { act := "DL 183/1995", art := "30", sub := "", ctx := "" }, { act := "DL 183/1995", art := "31", sub := "", ctx := "" }, { act := "DL 183/1995", art := "32", sub := "", ctx := "" }, { act := "DL 183/1995", art := "49", sub := "", ctx := "" }, { act := "DL 183/1995", art := "50", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 344-B/1982", art := "1", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "3", sub := "b", ctx := "decreto" }, { act := "DL 56/1997", art := "3", sub := "c", ctx := "decreto" }, { act := "DL 56/1997", art := "3", sub := "d", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "30", sub := "", ctx := "decreto" }, { act := "DL 56/1997", art := "31", sub := "", ctx := "decreto" }, { act := "DL 56/1997", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "25", sub := "", ctx := "decreto" }, { act := "DL 56/1997", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "27", sub := "n2", ctx := "decreto" }, { act := "DL 56/1997", art := "27", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "17", sub := "", ctx := "decreto" }, { act := "DL 56/1997", art := "28", sub := "", ctx := "decreto" }, { act := "DL 56/1997", art := "49", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "5", sub := "", ctx := "anexo" }, { act := "DL 56/1997", art := "6", sub := "", ctx := "anexo" }, { act := "DL 56/1997", art := "5", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "15", sub := "", ctx := "anexo" }, { act := "DL 56/1997", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "11", sub := "n8", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "13", sub := "n1", ctx := "anexo" }, { act := "DL 56/1997", art := "13", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "14", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 182/1995", art := "60", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 46/1994", art := "11", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "20", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "44", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "13", sub := "", ctx := "anexo" }, { act := "DL 56/1997", art := "15", sub := "", ctx := "anexo" }, { act := "DL 56/1997", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "19", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "13", sub := "", ctx := "anexo" }, { act := "DL 56/1997", art := "15", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "21", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56/1997", art := "49", sub := "", ctx := "anexo" }, { act := "DL 56/1997", art := "44", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 47344/1966", art := "509", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 182/1995", art := "65", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 182/1995", art := "17", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "1997-03-14", refs := [] }
] }

/-- DL 56-A/1997: Decreto-Lei n.º 56-A/97 - Diário da República n.º 62/1997, 1º Suplemento, Série I-A de 1997-03-14. -/
def a202092 : Act := { key := "DL 56-A/1997", title := "Decreto-Lei n.º 56-A/97 - Diário da República n.º 62/1997, 1º Suplemento, Série I-A de 1997-03-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "1", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 262/1986", art := "490", sub := "n1", ctx := "" }, { act := "DL 262/1986", art := "490", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "2", sub := "n2", ctx := "decreto" }, { act := "DL 56-A/1997", art := "4", sub := "n1/a", ctx := "decreto" }, { act := "DL 56-A/1997", art := "4", sub := "n1/d", ctx := "decreto" }, { act := "DL 56-A/1997", art := "4", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "1", sub := "n3", ctx := "decreto" }, { act := "DL 56-A/1997", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-14", refs := [{ act := "Lei 11/1990", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "2", sub := "n3", ctx := "decreto" }, { act := "DL 56-A/1997", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "1", sub := "n2", ctx := "decreto" }, { act := "DL 56-A/1997", art := "1", sub := "", ctx := "decreto" }, { act := "Lei 11/1990", art := "6", sub := "", ctx := "" }, { act := "Lei 11/1990", art := "7", sub := "", ctx := "" }, { act := "DL 56-A/1997", art := "2", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "3", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "4", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "5", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "6", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "7", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "10", sub := "n1/o", ctx := "decreto" }, { act := "DL 56-A/1997", art := "8", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "17", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "18", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "19", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "9", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "10", sub := "n2", ctx := "decreto" }, { act := "DL 56-A/1997", art := "10", sub := "n1", ctx := "decreto" }, { act := "DL 56-A/1997", art := "22", sub := "n3", ctx := "decreto" }, { act := "DL 56-A/1997", art := "22", sub := "n4", ctx := "decreto" }, { act := "DL 56-A/1997", art := "12", sub := "n2", ctx := "decreto" }, { act := "DL 56-A/1997", art := "10", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "9", sub := "n1/c", ctx := "decreto" }, { act := "DL 56-A/1997", art := "4", sub := "n5", ctx := "decreto" }, { act := "DL 56-A/1997", art := "7", sub := "n4", ctx := "decreto" }, { act := "DL 56-A/1997", art := "11", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "24", sub := "n2", ctx := "decreto" }, { act := "DL 56-A/1997", art := "15", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "25", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "12", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "9", sub := "n1/a", ctx := "decreto" }, { act := "DL 56-A/1997", art := "13", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "14", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "13", sub := "n1", ctx := "decreto" }, { act := "DL 56-A/1997", art := "17", sub := "n1", ctx := "decreto" }, { act := "DL 56-A/1997", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "4", sub := "n2", ctx := "decreto" }, { act := "DL 56-A/1997", art := "4", sub := "n4", ctx := "decreto" }, { act := "DL 56-A/1997", art := "10", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "12", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "9", sub := "n1/a", ctx := "decreto" }, { act := "DL 56-A/1997", art := "6", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "9", sub := "n1/b", ctx := "decreto" }, { act := "DL 56-A/1997", art := "15", sub := "n2", ctx := "decreto" }, { act := "DL 56-A/1997", art := "15", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "15", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "15", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "19", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "17", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "18", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "19", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "15", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "19", sub := "n6", ctx := "decreto" }, { act := "DL 56-A/1997", art := "19", sub := "n10", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "28", sub := "", ctx := "decreto" }, { act := "DL 56-A/1997", art := "11", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "28", sub := "", ctx := "decreto" }, { act := "Lei 11/1990", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1997-03-14", refs := [{ act := "DL 56-A/1997", art := "25", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1997-03-14", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1997-03-14", refs := [] }
] }

/-- DLR 1/1997/A: Decreto Legislativo Regional n.º 1/97/A - Diário da República n.º 63/1997, Série I-A de 1997-03-15. -/
def a202094 : Act := { key := "DLR 1/1997/A", title := "Decreto Legislativo Regional n.º 1/97/A - Diário da República n.º 63/1997, Série I-A de 1997-03-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-15", refs := [] }
] }

/-- DRR 5/1997/M: Decreto Regulamentar Regional n.º 5/97/M - Diário da República n.º 64/1997, Série I-B de 1997-03-17. -/
def a202096 : Act := { key := "DRR 5/1997/M", title := "Decreto Regulamentar Regional n.º 5/97/M - Diário da República n.º 64/1997, Série I-B de 1997-03-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-17", refs := [{ act := "DRR 5/1997/M", art := "3", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-17", refs := [{ act := "DRR 5/1997/M", art := "3", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-03-17", refs := [{ act := "DRR 5/1997/M", art := "11", sub := "", ctx := "decreto" }, { act := "DRR 5/1997/M", art := "14", sub := "", ctx := "decreto" }, { act := "DRR 5/1997/M", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1997-03-17", refs := [{ act := "DRR 3/1978/M", art := "28", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1997-03-17", refs := [{ act := "DRR 5/1997/M", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1997-03-17", refs := [] }
] }

/-- DRR 6/1997/M: Decreto Regulamentar Regional n.º 6/97/M - Diário da República n.º 64/1997, Série I-B de 1997-03-17. -/
def a202099 : Act := { key := "DRR 6/1997/M", title := "Decreto Regulamentar Regional n.º 6/97/M - Diário da República n.º 64/1997, Série I-B de 1997-03-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-17", refs := [{ act := "DLR 24-A/1996/M", art := "1", sub := "h", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1997-03-17", refs := [{ act := "DRR 6/1997/M", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1997-03-17", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1997-03-17", refs := [] }
] }

/-- DL 57/1997: Decreto-Lei n.º 57/97 - Diário da República n.º 65/1997, Série I-A de 1997-03-18. -/
def a202100 : Act := { key := "DL 57/1997", title := "Decreto-Lei n.º 57/97 - Diário da República n.º 65/1997, Série I-A de 1997-03-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1997-03-18", refs := [] }
] }

/-- DLR 2/1997/A: Decreto Legislativo Regional n.º 2/97/A - Diário da República n.º 65/1997, Série I-A de 1997-03-18. -/
def a202101 : Act := { key := "DLR 2/1997/A", title := "Decreto Legislativo Regional n.º 2/97/A - Diário da República n.º 65/1997, Série I-A de 1997-03-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1997-03-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1997-03-18", refs := [] }
] }

/-- DLR 3/1997/A: Decreto Legislativo Regional n.º 3/97/A - Diário da República n.º 65/1997, Série I-A de 1997-03-18. -/
def a202103 : Act := { key := "DLR 3/1997/A", title := "Decreto Legislativo Regional n.º 3/97/A - Diário da República n.º 65/1997, Série I-A de 1997-03-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-03-18", refs := [] }
] }

/-- DLR 4/1997/A: Decreto Legislativo Regional n.º 4/97/A - Diário da República n.º 65/1997, Série I-A de 1997-03-18. -/
def a202104 : Act := { key := "DLR 4/1997/A", title := "Decreto Legislativo Regional n.º 4/97/A - Diário da República n.º 65/1997, Série I-A de 1997-03-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1997-03-18", refs := [{ act := "DLR 30/1996/A", art := "1", sub := "", ctx := "" }] }
] }

end PtLaw.Acts