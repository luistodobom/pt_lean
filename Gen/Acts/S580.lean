import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 14/1994: Decreto-Lei n.º 14/94 - Diário da República n.º 16/1994, Série I-A de 1994-01-20. -/
def a190311 : Act := { key := "DL 14/1994", title := "Decreto-Lei n.º 14/94 - Diário da República n.º 16/1994, Série I-A de 1994-01-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-20", refs := [{ act := "DL 14/1994", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-20", refs := [] }
] }

/-- Decreto 2/1994: Decreto n.º 2/94 - Diário da República n.º 16/1994, Série I-A de 1994-01-20. -/
def a190312 : Act := { key := "Decreto 2/1994", title := "Decreto n.º 2/94 - Diário da República n.º 16/1994, Série I-A de 1994-01-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-01-20", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-20", refs := [] }
] }

/-- Portaria 54/1994: Portaria n.º 54/94 - Diário da República n.º 17/1994, Série I-B de 1994-01-21. -/
def a190331 : Act := { key := "Portaria 54/1994", title := "Portaria n.º 54/94 - Diário da República n.º 17/1994, Série I-B de 1994-01-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-21", refs := [{ act := "DL 219/1992", art := "4", sub := "n5", ctx := "" }, { act := "DL 219/1992", art := "6", sub := "", ctx := "" }, { act := "DL 219/1992", art := "7", sub := "", ctx := "" }, { act := "DL 219/1992", art := "11", sub := "n2", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n6/c", ctx := "" }, { act := "DL 219/1992", art := "10", sub := "n1/c", ctx := "" }, { act := "DL 219/1992", art := "10", sub := "n1/b", ctx := "" }, { act := "DL 219/1992", art := "14", sub := "n2", ctx := "" }, { act := "DL 219/1992", art := "14", sub := "n4", ctx := "" }, { act := "DL 219/1992", art := "15", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-21", refs := [{ act := "Portaria 54/1994", art := "3", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-21", refs := [{ act := "DL 219/1992", art := "3", sub := "n2", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n6/b", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-21", refs := [{ act := "DL 219/1992", art := "3", sub := "n1", ctx := "" }] }
] }

/-- DL 16/1994: Decreto-Lei n.º 16/94 - Diário da República n.º 18/1994, Série I-A de 1994-01-22. -/
def a190342 : Act := { key := "DL 16/1994", title := "Decreto-Lei n.º 16/94 - Diário da República n.º 18/1994, Série I-A de 1994-01-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1994-01-22", refs := [{ act := "Lei 108/1988", art := "1", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 47344/1966", art := "188", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "6", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "6", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "14", sub := "n2", ctx := "anexo" }, { act := "DL 16/1994", art := "14", sub := "n3", ctx := "anexo" }, { act := "DL 16/1994", art := "15", sub := "n2", ctx := "anexo" }, { act := "DL 16/1994", art := "15", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "14", sub := "n2", ctx := "anexo" }, { act := "DL 16/1994", art := "14", sub := "n3", ctx := "anexo" }, { act := "DL 16/1994", art := "14", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "15", sub := "n2", ctx := "anexo" }, { act := "DL 16/1994", art := "15", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "58", status := .revoked, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "59", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "52", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "60", status := .revoked, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "61", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "62", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "63", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "64", status := .revoked, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "65", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "55", sub := "", ctx := "anexo" }, { act := "DL 16/1994", art := "56", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "66", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "67", status := .revoked, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "68", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "69", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "70", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "71", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "72", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "73", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "74", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "75", status := .inForce, vigor := "1994-01-22", refs := [] },
    { ctx := "anexo", label := "76", status := .inForce, vigor := "1994-01-22", refs := [{ act := "DL 16/1994", art := "55", sub := "", ctx := "anexo" }, { act := "DL 16/1994", art := "66", sub := "", ctx := "anexo" }] }
] }

/-- DL 17/1994: Decreto-Lei n.º 17/94 - Diário da República n.º 20/1994, Série I-A de 1994-01-25. -/
def a190356 : Act := { key := "DL 17/1994", title := "Decreto-Lei n.º 17/94 - Diário da República n.º 20/1994, Série I-A de 1994-01-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DL 350/1988", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DL 17/1994", art := "1", sub := "", ctx := "decreto" }, { act := "DL 17/1994", art := "2", sub := "", ctx := "decreto" }, { act := "DL 17/1994", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-01-25", refs := [] }
] }

/-- DL 18/1994: Decreto-Lei n.º 18/94 - Diário da República n.º 20/1994, Série I-A de 1994-01-25. -/
def a190357 : Act := { key := "DL 18/1994", title := "Decreto-Lei n.º 18/94 - Diário da República n.º 20/1994, Série I-A de 1994-01-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DL 46/1986", art := "1", sub := "", ctx := "" }, { act := "DL 353-A/1989", art := "37", sub := "n1", ctx := "" }, { act := "DL 353-A/1989", art := "37", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DL 248/1985", art := "17", sub := "n3", ctx := "" }, { act := "DL 248/1985", art := "17", sub := "n7", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-01-25", refs := [] }
] }

/-- DLR 1/1994/A: Decreto Legislativo Regional n.º 1/94/A - Diário da República n.º 20/1994, Série I-A de 1994-01-25. -/
def a190360 : Act := { key := "DLR 1/1994/A", title := "Decreto Legislativo Regional n.º 1/94/A - Diário da República n.º 20/1994, Série I-A de 1994-01-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-25", refs := [] }
] }

/-- DRR 1/1994/A: Decreto Regulamentar Regional n.º 1/94/A - Diário da República n.º 20/1994, Série I-B de 1994-01-25. -/
def a190361 : Act := { key := "DRR 1/1994/A", title := "Decreto Regulamentar Regional n.º 1/94/A - Diário da República n.º 20/1994, Série I-B de 1994-01-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DRg 3/1978/A", art := "20", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DLR 36/1988/A", art := "4", sub := "n3", ctx := "" }, { act := "DLR 1/1993/A", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DRR 1/1994/A", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DRR 1/1984/A", art := "4", sub := "n9", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DLR 3/1988/A", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-01-25", refs := [] }
] }

/-- DL 19/1994: Decreto-Lei n.º 19/94 - Diário da República n.º 20/1994, Série I-A de 1994-01-25. -/
def a190363 : Act := { key := "DL 19/1994", title := "Decreto-Lei n.º 19/94 - Diário da República n.º 20/1994, Série I-A de 1994-01-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-25", refs := [{ act := "DL 19/1994", art := "5", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 60/1994: Portaria n.º 60/94 - Diário da República n.º 20/1994, Série I-B de 1994-01-25. -/
def a190366 : Act := { key := "Portaria 60/1994", title := "Portaria n.º 60/94 - Diário da República n.º 20/1994, Série I-B de 1994-01-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-01-25", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-01-25", refs := [] }
] }

/-- Decreto 3/1994: Decreto n.º 3/94 - Diário da República n.º 21/1994, Série I-A de 1994-01-26. -/
def a190382 : Act := { key := "Decreto 3/1994", title := "Decreto n.º 3/94 - Diário da República n.º 21/1994, Série I-A de 1994-01-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-01-26", refs := [] }
] }

/-- DL 20/1994: Decreto-Lei n.º 20/94 - Diário da República n.º 21/1994, Série I-A de 1994-01-26. -/
def a190383 : Act := { key := "DL 20/1994", title := "Decreto-Lei n.º 20/94 - Diário da República n.º 21/1994, Série I-A de 1994-01-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-26", refs := [] }
] }

/-- DL 23/1994: Decreto-Lei n.º 23/94 - Diário da República n.º 22/1994, Série I-A de 1994-01-27. -/
def a190409 : Act := { key := "DL 23/1994", title := "Decreto-Lei n.º 23/94 - Diário da República n.º 22/1994, Série I-A de 1994-01-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-27", refs := [] }
] }

/-- DL 22/1994: Decreto-Lei n.º 22/94 - Diário da República n.º 22/1994, Série I-A de 1994-01-27. -/
def a190411 : Act := { key := "DL 22/1994", title := "Decreto-Lei n.º 22/94 - Diário da República n.º 22/1994, Série I-A de 1994-01-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-27", refs := [{ act := "DL 298/1992", art := "196", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-01-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-27", refs := [{ act := "DL 237/1991", art := "10", sub := "", ctx := "" }] }
] }

/-- RCM 7/1994: Resolução do Conselho de Ministros n.º 7/94 - Diário da República n.º 23/1994, Série I-B de 1994-01-28. -/
def a190426 : Act := { key := "RCM 7/1994", title := "Resolução do Conselho de Ministros n.º 7/94 - Diário da República n.º 23/1994, Série I-B de 1994-01-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "6", sub := "n3/g", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "6", sub := "n3/d", ctx := "decreto" }, { act := "RCM 7/1994", art := "6", sub := "n3/e", ctx := "decreto" }, { act := "RCM 7/1994", art := "6", sub := "n3/f", ctx := "decreto" }, { act := "RCM 7/1994", art := "6", sub := "n3/g", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "11", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "8", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "8", sub := "n5", ctx := "decreto" }, { act := "RCM 7/1994", art := "26", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "8", sub := "n5", ctx := "decreto" }, { act := "RCM 7/1994", art := "26", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "26", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-01-28", refs := [{ act := "RCM 7/1994", art := "8", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1994-01-28", refs := [] }
] }

/-- DR 2/1994: Decreto Regulamentar n.º 2/94 - Diário da República n.º 23/1994, Série I-B de 1994-01-28. -/
def a190444 : Act := { key := "DR 2/1994", title := "Decreto Regulamentar n.º 2/94 - Diário da República n.º 23/1994, Série I-B de 1994-01-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DR 2/1994", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DL 280/1993", art := "12", sub := "", ctx := "" }, { act := "DL 358/1989", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DR 2/1994", art := "4", sub := "", ctx := "decreto" }, { act := "DR 2/1994", art := "9", sub := "n1/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DR 2/1994", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DL 280/1993", art := "12", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DL 280/1993", art := "12", sub := "", ctx := "" }] }
] }

/-- Portaria 63/1994: Portaria n.º 63/94 - Diário da República n.º 23/1994, Série I-B de 1994-01-28. -/
def a190445 : Act := { key := "Portaria 63/1994", title := "Portaria n.º 63/94 - Diário da República n.º 23/1994, Série I-B de 1994-01-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-28", refs := [{ act := "Portaria 63/1994", art := "4", sub := "a", ctx := "decreto" }, { act := "Portaria 63/1994", art := "4", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-28", refs := [{ act := "Portaria 63/1994", art := "4", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DL 448/1991", art := "26", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DL 232/1992", art := "10", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-01-28", refs := [{ act := "DL 232/1992", art := "13", sub := "", ctx := "" }, { act := "DL 232/1992", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-01-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-01-28", refs := [] }
] }

/-- DLR 2/1994/A: Decreto Legislativo Regional n.º 2/94/A - Diário da República n.º 24/1994, Série I-A de 1994-01-29. -/
def a190448 : Act := { key := "DLR 2/1994/A", title := "Decreto Legislativo Regional n.º 2/94/A - Diário da República n.º 24/1994, Série I-A de 1994-01-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-29", refs := [{ act := "DL 323/1989", art := "9", sub := "n2/c", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-29", refs := [{ act := "DL 323/1989", art := "15", sub := "n7", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-29", refs := [{ act := "DL 323/1989", art := "5", sub := "n2", ctx := "" }, { act := "DL 323/1989", art := "5", sub := "n3", ctx := "" }] }
] }

/-- DLR 4/1994/A: Decreto Legislativo Regional n.º 4/94/A - Diário da República n.º 24/1994, Série I-A de 1994-01-29. -/
def a190449 : Act := { key := "DLR 4/1994/A", title := "Decreto Legislativo Regional n.º 4/94/A - Diário da República n.º 24/1994, Série I-A de 1994-01-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-29", refs := [{ act := "DL 52/1991", art := "5", sub := "", ctx := "" }, { act := "DL 498/1988", art := "16", sub := "j", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-29", refs := [] }
] }

/-- Decreto 4/1994: Decreto n.º 4/94 - Diário da República n.º 24/1994, Série I-A de 1994-01-29. -/
def a190450 : Act := { key := "Decreto 4/1994", title := "Decreto n.º 4/94 - Diário da República n.º 24/1994, Série I-A de 1994-01-29.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-29", refs := [{ act := "Decreto 4/1994", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-29", refs := [{ act := "Decreto 4/1994", art := "6", sub := "a", ctx := "decreto" }, { act := "Decreto 4/1994", art := "6", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-01-29", refs := [] }
] }

/-- DLR 3/1994/A: Decreto Legislativo Regional n.º 3/94/A - Diário da República n.º 24/1994, Série I-A de 1994-01-29. -/
def a190451 : Act := { key := "DLR 3/1994/A", title := "Decreto Legislativo Regional n.º 3/94/A - Diário da República n.º 24/1994, Série I-A de 1994-01-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-01-29", refs := [{ act := "DL 498/1988", art := "6", sub := "n3/b", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-01-29", refs := [{ act := "DLR 3/1994/A", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-01-29", refs := [{ act := "DL 498/1988", art := "24", sub := "n2/a", ctx := "" }, { act := "DL 498/1988", art := "24", sub := "n2/b", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-01-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-01-29", refs := [] }
] }

/-- DL 25/1994: Decreto-Lei n.º 25/94 - Diário da República n.º 26/1994, Série I-A de 1994-02-01. -/
def a190472 : Act := { key := "DL 25/1994", title := "Decreto-Lei n.º 25/94 - Diário da República n.º 26/1994, Série I-A de 1994-02-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1994-02-01", refs := [] }
] }

/-- DL 26/1994: Decreto-Lei n.º 26/94 - Diário da República n.º 26/1994, Série I-A de 1994-02-01. -/
def a190473 : Act := { key := "DL 26/1994", title := "Decreto-Lei n.º 26/94 - Diário da República n.º 26/1994, Série I-A de 1994-02-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1994-02-01", refs := [] }
] }

/-- Portaria 69/1994: Portaria n.º 69/94 - Diário da República n.º 26/1994, 1º Suplemento, Série I-B de 1994-02-01. -/
def a190474 : Act := { key := "Portaria 69/1994", title := "Portaria n.º 69/94 - Diário da República n.º 26/1994, 1º Suplemento, Série I-B de 1994-02-01.", articles := [
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-01", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1994-02-01", refs := [{ act := "Portaria 69/1994", art := "12", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "14", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "15", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "16", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "23", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "21", sub := "n2", ctx := "decreto" }, { act := "Portaria 69/1994", art := "9", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "11", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "13", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "19", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "19-A", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "20", sub := "", ctx := "decreto" }, { act := "DL 291/1979", art := "57", sub := "", ctx := "" }, { act := "DL 291/1979", art := "62", sub := "", ctx := "" }, { act := "DL 291/1979", art := "64", sub := "", ctx := "" }, { act := "DL 291/1979", art := "66", sub := "", ctx := "" }, { act := "DL 291/1979", art := "83", sub := "", ctx := "" }, { act := "Portaria 69/1994", art := "57", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "62", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "64", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "66", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "63", sub := "", ctx := "decreto" }, { act := "Portaria 69/1994", art := "83", sub := "", ctx := "decreto" }] }
] }

/-- RCM 8/1994: Resolução do Conselho de Ministros n.º 8/94 - Diário da República n.º 27/1994, Série I-B de 1994-02-02. -/
def a190475 : Act := { key := "RCM 8/1994", title := "Resolução do Conselho de Ministros n.º 8/94 - Diário da República n.º 27/1994, Série I-B de 1994-02-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "36", sub := "", ctx := "decreto" }, { act := "RCM 8/1994", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-02", refs := [{ act := "Lei 2110/1961", art := "48", sub := "", ctx := "" }, { act := "Lei 2110/1961", art := "50", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 597/1973", art := "1", sub := "", ctx := "" }, { act := "DR 32/1984", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 38382/1951", art := "123", sub := "", ctx := "" }, { act := "DL 38382/1951", art := "124", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 448/1991", art := "5", sub := "", ctx := "" }, { act := "RCM 8/1994", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 448/1991", art := "5", sub := "", ctx := "" }, { act := "RCM 8/1994", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 448/1991", art := "15", sub := "", ctx := "" }, { act := "DL 448/1991", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "35", sub := "", ctx := "decreto" }, { act := "RCM 8/1994", art := "44", sub := "", ctx := "decreto" }, { act := "DL 448/1991", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "35", sub := "", ctx := "decreto" }, { act := "RCM 8/1994", art := "44", sub := "", ctx := "decreto" }, { act := "DL 448/1991", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 93/1990", art := "4", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1994-02-02", refs := [{ act := "DL 213/1992", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1994-02-02", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "37", sub := "", ctx := "decreto" }, { act := "DL 93/1990", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "35", sub := "b", ctx := "decreto" }, { act := "RCM 8/1994", art := "35", sub := "c", ctx := "decreto" }, { act := "RCM 8/1994", art := "37", sub := "n1", ctx := "decreto" }, { act := "RCM 8/1994", art := "37", sub := "n2", ctx := "decreto" }, { act := "RCM 8/1994", art := "38", sub := "n1", ctx := "decreto" }, { act := "RCM 8/1994", art := "38", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1994-02-02", refs := [{ act := "RCM 8/1994", art := "17", sub := "", ctx := "decreto" }, { act := "RCM 8/1994", art := "17", sub := "", ctx := "" }, { act := "RCM 8/1994", art := "22", sub := "", ctx := "decreto" }, { act := "Lei 13/1985", art := "39", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1994-02-02", refs := [] }
] }

/-- RAR 5/1994: Resolução da Assembleia da República n.º 5/94 - Diário da República n.º 28/1994, Série I-A de 1994-02-03. -/
def a190488 : Act := { key := "RAR 5/1994", title := "Resolução da Assembleia da República n.º 5/94 - Diário da República n.º 28/1994, Série I-A de 1994-02-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 5/1994", art := "15", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 5/1994", art := "12", sub := "a", ctx := "decreto" }, { act := "RAR 5/1994", art := "12", sub := "c", ctx := "decreto" }, { act := "RAR 5/1994", art := "12", sub := "d", ctx := "decreto" }, { act := "RAR 5/1994", art := "12", sub := "e", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-03", refs := [] }
] }

/-- RAR 4/1994: Resolução da Assembleia da República n.º 4/94 - Diário da República n.º 28/1994, Série I-A de 1994-02-03. -/
def a190489 : Act := { key := "RAR 4/1994", title := "Resolução da Assembleia da República n.º 4/94 - Diário da República n.º 28/1994, Série I-A de 1994-02-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 4/1994", art := "8", sub := "", ctx := "decreto" }, { act := "RAR 4/1994", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-03", refs := [] }
] }

/-- RAR 3/1994: Resolução da Assembleia da República n.º 3/94 - Diário da República n.º 28/1994, Série I-A de 1994-02-03. -/
def a190490 : Act := { key := "RAR 3/1994", title := "Resolução da Assembleia da República n.º 3/94 - Diário da República n.º 28/1994, Série I-A de 1994-02-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "11", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "3", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "9", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "8", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "5", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "7", sub := "n1", ctx := "decreto" }, { act := "RAR 3/1994", art := "10", sub := "e", ctx := "decreto" }, { act := "RAR 3/1994", art := "27", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "23", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "23", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "24", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "29", sub := "n1", ctx := "decreto" }, { act := "RAR 3/1994", art := "27", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "23", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "24", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "25", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "26", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "27", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "30", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-03", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-02-03", refs := [{ act := "RAR 3/1994", art := "169", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "3", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "5", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "3", sub := "n3", ctx := "decreto" }, { act := "RAR 3/1994", art := "8", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "2", sub := "a", ctx := "decreto" }, { act := "RAR 3/1994", art := "9", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "10", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "11", sub := "", ctx := "decreto" }, { act := "RAR 3/1994", art := "2", sub := "b", ctx := "decreto" }] }
] }

/-- RCM 10/1994: Resolução do Conselho de Ministros n.º 10/94 - Diário da República n.º 29/1994, 1º Suplemento, Série I-B de 1994-02-04. -/
def a190524 : Act := { key := "RCM 10/1994", title := "Resolução do Conselho de Ministros n.º 10/94 - Diário da República n.º 29/1994, 1º Suplemento, Série I-B de 1994-02-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-04", refs := [{ act := "Lei 11/1990", art := "6", sub := "", ctx := "" }, { act := "Lei 11/1990", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "16", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "7", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "9", sub := "", ctx := "decreto" }, { act := "RCM 10/1994", art := "10", sub := "n1", ctx := "decreto" }, { act := "RCM 10/1994", art := "9", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "11", sub := "", ctx := "decreto" }, { act := "RCM 10/1994", art := "9", sub := "", ctx := "decreto" }, { act := "RCM 10/1994", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "1", sub := "n3/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "14", sub := "", ctx := "decreto" }, { act := "RCM 10/1994", art := "3", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "9", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "24", sub := "n5", ctx := "decreto" }, { act := "RCM 10/1994", art := "24", sub := "n6", ctx := "decreto" }, { act := "RCM 10/1994", art := "21", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "26", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-04", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "28", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-04", refs := [{ act := "DL 410/1993", art := "5", sub := "", ctx := "" }, { act := "DL 410/1993", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "21", sub := "", ctx := "decreto" }, { act := "RCM 10/1994", art := "29", sub := "n1", ctx := "decreto" }, { act := "RCM 10/1994", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-04", refs := [{ act := "RCM 10/1994", art := "28", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-02-04", refs := [] }
] }

/-- RAR 6/1994: Resolução da Assembleia da República n.º 6/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05. -/
def a190526 : Act := { key := "RAR 6/1994", title := "Resolução da Assembleia da República n.º 6/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-05", refs := [{ act := "RAR 6/1994", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-05", refs := [{ act := "RAR 6/1994", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-05", refs := [{ act := "RAR 6/1994", art := "15", sub := "", ctx := "decreto" }, { act := "RAR 6/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-05", refs := [{ act := "RAR 6/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-05", refs := [{ act := "RAR 6/1994", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 6/1994", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-05", refs := [{ act := "RAR 6/1994", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-05", refs := [] }
] }

/-- DL 28/1994: Decreto-Lei n.º 28/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05. -/
def a190529 : Act := { key := "DL 28/1994", title := "Decreto-Lei n.º 28/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-05", refs := [] }
] }

/-- DL 30/1994: Decreto-Lei n.º 30/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05. -/
def a190530 : Act := { key := "DL 30/1994", title := "Decreto-Lei n.º 30/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-05", refs := [] }
] }

/-- DL 29/1994: Decreto-Lei n.º 29/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05. -/
def a190531 : Act := { key := "DL 29/1994", title := "Decreto-Lei n.º 29/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1994-02-05", refs := [] }
] }

/-- DL 31/1994: Decreto-Lei n.º 31/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05. -/
def a190532 : Act := { key := "DL 31/1994", title := "Decreto-Lei n.º 31/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-05", refs := [{ act := "DL 31/1994", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-05", refs := [{ act := "DL 31/1994", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-05", refs := [] }
] }

/-- DL 27/1994: Decreto-Lei n.º 27/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05. -/
def a190533 : Act := { key := "DL 27/1994", title := "Decreto-Lei n.º 27/94 - Diário da República n.º 30/1994, Série I-A de 1994-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1994-02-05", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-05", refs := [] }
] }

/-- Assento 2/1994: Assento n.º 2/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08. -/
def a190550 : Act := { key := "Assento 2/1994", title := "Assento n.º 2/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08.", articles := [
    { ctx := "decreto", label := "820", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "856", status := .inForce, vigor := "1994-02-08", refs := [{ act := "DL 47344/1966", art := "820", sub := "", ctx := "" }, { act := "Assento 2/1994", art := "862", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "856", sub := "n1", ctx := "decreto" }, { act := "Assento 2/1994", art := "863", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "153", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "858", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "856", sub := "n2", ctx := "decreto" }, { act := "Lei 41/2013", art := "519", sub := "n1", ctx := "" }, { act := "Assento 2/1994", art := "856", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "154", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "302", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "380", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "73", sub := "", ctx := "decreto" }, { act := "Assento 2/1994", art := "96", sub := "n2", ctx := "decreto" }, { act := "Assento 2/1994", art := "39", sub := "n3", ctx := "decreto" }, { act := "Assento 2/1994", art := "647", sub := "n2", ctx := "decreto" }, { act := "DL 47344/1966", art := "2", sub := "", ctx := "" }, { act := "Assento 2/1994", art := "114", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 36/1994: Decreto-Lei n.º 36/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08. -/
def a190553 : Act := { key := "DL 36/1994", title := "Decreto-Lei n.º 36/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-08", refs := [] }
] }

/-- DL 35/1994: Decreto-Lei n.º 35/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08. -/
def a190554 : Act := { key := "DL 35/1994", title := "Decreto-Lei n.º 35/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-08", refs := [{ act := "DL 35/1994", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-08", refs := [{ act := "DL 35/1994", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 5/1994: DECRETO n.º 5/94 - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº [32], de 08.02.1994, Pág. 617 -/
def a190555 : Act := { key := "Decreto 5/1994", title := "DECRETO n.º 5/94 - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº [32], de 08.02.1994, Pág. 617", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-08", refs := [{ act := "Decreto 5/1994", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-08", refs := [{ act := "Decreto 5/1994", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-08", refs := [{ act := "Decreto 5/1994", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-08", refs := [] }
] }

/-- Decreto 6/1994: Decreto n.º 6/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08. -/
def a190556 : Act := { key := "Decreto 6/1994", title := "Decreto n.º 6/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-08", refs := [] }
] }

/-- DL 33/1994: Decreto-Lei n.º 33/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08. -/
def a190558 : Act := { key := "DL 33/1994", title := "Decreto-Lei n.º 33/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-08", refs := [] }
] }

/-- DL 34/1994: Decreto-Lei n.º 34/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08. -/
def a190559 : Act := { key := "DL 34/1994", title := "Decreto-Lei n.º 34/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-08", refs := [] }
] }

/-- DL 37/1994: Decreto-Lei n.º 37/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08. -/
def a190560 : Act := { key := "DL 37/1994", title := "Decreto-Lei n.º 37/94 - Diário da República n.º 32/1994, Série I-A de 1994-02-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-08", refs := [{ act := "DL 215/1989", art := "41", sub := "", ctx := "" }, { act := "DL 84/1993", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1994-02-08", refs := [] }
] }

/-- DR 3/1994: Decreto Regulamentar n.º 3/94 - Diário da República n.º 33/1994, Série I-B de 1994-02-09. -/
def a190576 : Act := { key := "DR 3/1994", title := "Decreto Regulamentar n.º 3/94 - Diário da República n.º 33/1994, Série I-B de 1994-02-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-09", refs := [] },
    { ctx := "decreto", label := "10-A", status := .revoked, vigor := "1994-02-09", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-09", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-09", refs := [] }
] }

/-- Portaria 101/1994: Portaria n.º 101/94 - Diário da República n.º 33/1994, Série I-B de 1994-02-09. -/
def a190581 : Act := { key := "Portaria 101/1994", title := "Portaria n.º 101/94 - Diário da República n.º 33/1994, Série I-B de 1994-02-09.", articles := [
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1994-02-09", refs := [] }
] }

/-- Portaria 102/1994: Portaria n.º 102/94 - Diário da República n.º 34/1994, Série I-B de 1994-02-10. -/
def a190593 : Act := { key := "Portaria 102/1994", title := "Portaria n.º 102/94 - Diário da República n.º 34/1994, Série I-B de 1994-02-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-10", refs := [] }
] }

/-- DL 39/1994: Decreto-Lei n.º 39/94 - Diário da República n.º 35/1994, Série I-A de 1994-02-11. -/
def a190615 : Act := { key := "DL 39/1994", title := "Decreto-Lei n.º 39/94 - Diário da República n.º 35/1994, Série I-A de 1994-02-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-11", refs := [] }
] }

/-- DL 40/1994: Decreto-Lei n.º 40/94 - Diário da República n.º 35/1994, Série I-A de 1994-02-11. -/
def a190616 : Act := { key := "DL 40/1994", title := "Decreto-Lei n.º 40/94 - Diário da República n.º 35/1994, Série I-A de 1994-02-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1994-02-11", refs := [] }
] }

/-- DL 41/1994: Decreto-Lei n.º 41/94 - Diário da República n.º 35/1994, Série I-A de 1994-02-11. -/
def a190617 : Act := { key := "DL 41/1994", title := "Decreto-Lei n.º 41/94 - Diário da República n.º 35/1994, Série I-A de 1994-02-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-11", refs := [{ act := "DL 41/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-11", refs := [{ act := "DL 41/1994", art := "5", sub := "", ctx := "decreto" }, { act := "DL 41/1994", art := "4", sub := "", ctx := "decreto" }, { act := "DL 41/1994", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 41/1994", art := "6", sub := "n3", ctx := "decreto" }, { act := "DL 41/1994", art := "7", sub := "", ctx := "decreto" }, { act := "DL 41/1994", art := "9", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-11", refs := [] }
] }

/-- Decreto 7/1994: Decreto n.º 7/94 - Diário da República n.º 37/1994, Série I-A de 1994-02-14. -/
def a190626 : Act := { key := "Decreto 7/1994", title := "Decreto n.º 7/94 - Diário da República n.º 37/1994, Série I-A de 1994-02-14.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-14", refs := [] }
] }

/-- DL 42/1994: Decreto-Lei n.º 42/94 - Diário da República n.º 37/1994, Série I-A de 1994-02-14. -/
def a190627 : Act := { key := "DL 42/1994", title := "Decreto-Lei n.º 42/94 - Diário da República n.º 37/1994, Série I-A de 1994-02-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-14", refs := [{ act := "Lei 71/1988", art := "1", sub := "n2/e", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1994-02-14", refs := [{ act := "DL 42/1994", art := "8", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1994-02-14", refs := [{ act := "DL 42/1994", art := "9", sub := "n2/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1994-02-14", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1994-02-14", refs := [] }
] }

/-- DRR 2/1994/A: Decreto Regulamentar Regional n.º 2/94/A - Diário da República n.º 39/1994, Série I-B de 1994-02-16. -/
def a190631 : Act := { key := "DRR 2/1994/A", title := "Decreto Regulamentar Regional n.º 2/94/A - Diário da República n.º 39/1994, Série I-B de 1994-02-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-16", refs := [] }
] }

/-- DL 43/1994: Decreto-Lei n.º 43/94 - Diário da República n.º 40/1994, Série I-A de 1994-02-17. -/
def a190640 : Act := { key := "DL 43/1994", title := "Decreto-Lei n.º 43/94 - Diário da República n.º 40/1994, Série I-A de 1994-02-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1994-02-17", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1994-02-17", refs := [] }
] }

/-- DRR 1/1994/M: Decreto Regulamentar Regional n.º 1/94/M - Diário da República n.º 41/1994, Série I-B de 1994-02-18. -/
def a190658 : Act := { key := "DRR 1/1994/M", title := "Decreto Regulamentar Regional n.º 1/94/M - Diário da República n.º 41/1994, Série I-B de 1994-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-18", refs := [] }
] }

/-- Portaria 112/1994: Portaria n.º 112/94 - Diário da República n.º 41/1994, Série I-B de 1994-02-18. -/
def a190661 : Act := { key := "Portaria 112/1994", title := "Portaria n.º 112/94 - Diário da República n.º 41/1994, Série I-B de 1994-02-18.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1994-02-18", refs := [] }
] }

/-- DR 4/1994: Decreto Regulamentar n.º 4/94 - Diário da República n.º 41/1994, Série I-B de 1994-02-18. -/
def a190664 : Act := { key := "DR 4/1994", title := "Decreto Regulamentar n.º 4/94 - Diário da República n.º 41/1994, Série I-B de 1994-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "27", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "28", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "29", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "30", status := .revoked, vigor := "1994-02-18", refs := [] },
    { ctx := "anexo", label := "31", status := .revoked, vigor := "1994-02-18", refs := [] }
] }

/-- Lei 1/1994: Lei n.º 1/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19. -/
def a190666 : Act := { key := "Lei 1/1994", title := "Lei n.º 1/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-19", refs := [{ act := "DL 295-A/1990", art := "86", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-19", refs := [] }
] }

/-- Lei 2/1994: Lei n.º 2/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19. -/
def a190667 : Act := { key := "Lei 2/1994", title := "Lei n.º 2/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-19", refs := [{ act := "Lei 2/1994", art := "94", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-19", refs := [{ act := "Lei 10/1991", art := "17", sub := "", ctx := "" }, { act := "Lei 10/1991", art := "18", sub := "", ctx := "" }, { act := "Lei 10/1991", art := "19", sub := "", ctx := "" }] }
] }

/-- DL 44/1994: Decreto-Lei n.º 44/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19. -/
def a190668 : Act := { key := "DL 44/1994", title := "Decreto-Lei n.º 44/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-19", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-19", refs := [] }
] }

/-- Decreto 8/1994: Decreto n.º 8/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19. -/
def a190669 : Act := { key := "Decreto 8/1994", title := "Decreto n.º 8/94 - Diário da República n.º 42/1994, Série I-A de 1994-02-19.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-19", refs := [] }
] }

end PtLaw.Acts