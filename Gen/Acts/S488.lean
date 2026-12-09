import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 58/1987: Decreto-Lei n.º 58/87 - Diário da República n.º 27/1987, Série I de 1987-02-02. -/
def a163347 : Act := { key := "DL 58/1987", title := "Decreto-Lei n.º 58/87 - Diário da República n.º 27/1987, Série I de 1987-02-02.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1987-02-02", refs := [] }
] }

/-- DL 59/1987: Decreto-Lei n.º 59/87 - Diário da República n.º 27/1987, Série I de 1987-02-02. -/
def a163348 : Act := { key := "DL 59/1987", title := "Decreto-Lei n.º 59/87 - Diário da República n.º 27/1987, Série I de 1987-02-02.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1987-02-02", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1987-02-02", refs := [] }
] }

/-- DL 60/1987: Decreto-Lei n.º 60/87 - Diário da República n.º 27/1987, Série I de 1987-02-02. -/
def a163349 : Act := { key := "DL 60/1987", title := "Decreto-Lei n.º 60/87 - Diário da República n.º 27/1987, Série I de 1987-02-02.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1987-02-02", refs := [] },
    { ctx := "decreto", label := "13-A", status := .revoked, vigor := "1987-02-02", refs := [] }
] }

/-- DL 61/1987: Decreto-Lei n.º 61/87 - Diário da República n.º 28/1987, Série I de 1987-02-03. -/
def a163360 : Act := { key := "DL 61/1987", title := "Decreto-Lei n.º 61/87 - Diário da República n.º 28/1987, Série I de 1987-02-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-03", refs := [] }
] }

/-- Portaria 75/1987: Portaria n.º 75/87 - Diário da República n.º 28/1987, Série I de 1987-02-03. -/
def a163368 : Act := { key := "Portaria 75/1987", title := "Portaria n.º 75/87 - Diário da República n.º 28/1987, Série I de 1987-02-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 75/1987", art := "2", sub := "n2", ctx := "decreto" }, { act := "Portaria 75/1987", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 75/1987", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 75/1987", art := "2", sub := "n2", ctx := "decreto" }, { act := "Portaria 75/1987", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 75/1987", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 75/1987", art := "2", sub := "n2", ctx := "decreto" }, { act := "Portaria 75/1987", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 75/1987", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "16", sub := "", ctx := "decreto" }, { act := "Portaria 75/1987", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "16", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1987-02-03", refs := [{ act := "Portaria 75/1987", art := "1", sub := "", ctx := "decreto" }, { act := "Portaria 75/1987", art := "12", sub := "", ctx := "decreto" }] }
] }

/-- DR 13/1987: DECRETO REGULAMENTAR n.º 13/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 29, de 04.02.1987, Pág. 438 -/
def a163388 : Act := { key := "DR 13/1987", title := "DECRETO REGULAMENTAR n.º 13/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 29, de 04.02.1987, Pág. 438", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-04", refs := [] }
] }

/-- DL 62/1987: Decreto-Lei n.º 62/87 - Diário da República n.º 29/1987, Série I de 1987-02-04. -/
def a163389 : Act := { key := "DL 62/1987", title := "Decreto-Lei n.º 62/87 - Diário da República n.º 29/1987, Série I de 1987-02-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-04", refs := [] }
] }

/-- Decreto 7/1987: DECRETO n.º 7/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 29, de 04.02.1987, Pág. 428 -/
def a163390 : Act := { key := "Decreto 7/1987", title := "DECRETO n.º 7/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 29, de 04.02.1987, Pág. 428", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto 7/1987", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto 7/1987", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto 7/1987", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto 7/1987", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto 7/1987", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "2", sub := "n1", ctx := "decreto" }, { act := "Decreto 7/1987", art := "3", sub := "n1", ctx := "decreto" }, { act := "Decreto 7/1987", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "12", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 7/1987", art := "14", sub := "", ctx := "decreto" }] }
] }

/-- Decreto do Governo 7/1987: Decreto do Governo n.º 7/87 - Diário da República n.º 29/1987, Série I de 1987-02-04. -/
def a163396 : Act := { key := "Decreto do Governo 7/1987", title := "Decreto do Governo n.º 7/87 - Diário da República n.º 29/1987, Série I de 1987-02-04.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto do Governo 7/1987", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto do Governo 7/1987", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto do Governo 7/1987", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto do Governo 7/1987", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-04", refs := [{ act := "Decreto do Governo 7/1987", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "2", sub := "n1", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "3", sub := "n1", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "12", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 7/1987", art := "14", sub := "", ctx := "decreto" }] }
] }

/-- DR 14/1987: Decreto Regulamentar n.º 14/87 - Diário da República n.º 30/1987, Série I de 1987-02-05. -/
def a163398 : Act := { key := "DR 14/1987", title := "Decreto Regulamentar n.º 14/87 - Diário da República n.º 30/1987, Série I de 1987-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-05", refs := [{ act := "DL 84-A/1985", art := "7", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1987-02-05", refs := [{ act := "DR 14/1987", art := "12", sub := "n1", ctx := "" }] }
] }

/-- DL 63/1987: Decreto-Lei n.º 63/87 - Diário da República n.º 30/1987, Série I de 1987-02-05. -/
def a163399 : Act := { key := "DL 63/1987", title := "Decreto-Lei n.º 63/87 - Diário da República n.º 30/1987, Série I de 1987-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-05", refs := [{ act := "DR 54/1982", art := "4", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-05", refs := [{ act := "DL 45103/1963", art := "22", sub := "", ctx := "" }] }
] }

/-- Decreto 8/1987: DECRETO n.º 8/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 30, de 05.02.1987, Pág. 451 -/
def a163403 : Act := { key := "Decreto 8/1987", title := "DECRETO n.º 8/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 30, de 05.02.1987, Pág. 451", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-05", refs := [] }
] }

/-- Decreto 9/1987: DECRETO n.º 9/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 30, de 05.02.1987, Pág. 454 -/
def a163404 : Act := { key := "Decreto 9/1987", title := "DECRETO n.º 9/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 30, de 05.02.1987, Pág. 454", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-05", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-05", refs := [] }
] }

/-- Decreto do Governo 8/1987: Decreto do Governo n.º 8/87 - Diário da República n.º 30/1987, Série I de 1987-02-05. -/
def a163407 : Act := { key := "Decreto do Governo 8/1987", title := "Decreto do Governo n.º 8/87 - Diário da República n.º 30/1987, Série I de 1987-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-05", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-05", refs := [] }
] }

/-- Decreto do Governo 9/1987: Decreto do Governo n.º 9/87 - Diário da República n.º 30/1987, Série I de 1987-02-05. -/
def a163408 : Act := { key := "Decreto do Governo 9/1987", title := "Decreto do Governo n.º 9/87 - Diário da República n.º 30/1987, Série I de 1987-02-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-05", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-05", refs := [] }
] }

/-- DR 15/1987: Decreto Regulamentar n.º 15/87 - Diário da República n.º 31/1987, Série I de 1987-02-06. -/
def a163410 : Act := { key := "DR 15/1987", title := "Decreto Regulamentar n.º 15/87 - Diário da República n.º 31/1987, Série I de 1987-02-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1987-02-06", refs := [] }
] }

/-- DL 64/1987: Decreto-Lei n.º 64/87 - Diário da República n.º 31/1987, Série I de 1987-02-06. -/
def a163412 : Act := { key := "DL 64/1987", title := "Decreto-Lei n.º 64/87 - Diário da República n.º 31/1987, Série I de 1987-02-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1987-02-06", refs := [] }
] }

/-- DL 65/1987: Decreto-Lei n.º 65/87 - Diário da República n.º 31/1987, Série I de 1987-02-06. -/
def a163413 : Act := { key := "DL 65/1987", title := "Decreto-Lei n.º 65/87 - Diário da República n.º 31/1987, Série I de 1987-02-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-06", refs := [] }
] }

/-- DL 66/1987: Decreto-Lei n.º 66/87 - Diário da República n.º 32/1987, Série I de 1987-02-07. -/
def a163417 : Act := { key := "DL 66/1987", title := "Decreto-Lei n.º 66/87 - Diário da República n.º 32/1987, Série I de 1987-02-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1987-02-07", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1987-02-07", refs := [] }
] }

/-- DL 67/1987: Decreto-Lei n.º 67/87 - Diário da República n.º 33/1987, Série I de 1987-02-09. -/
def a163429 : Act := { key := "DL 67/1987", title := "Decreto-Lei n.º 67/87 - Diário da República n.º 33/1987, Série I de 1987-02-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-09", refs := [] }
] }

/-- DL 68/1987: Decreto-Lei n.º 68/87 - Diário da República n.º 33/1987, Série I de 1987-02-09. -/
def a163430 : Act := { key := "DL 68/1987", title := "Decreto-Lei n.º 68/87 - Diário da República n.º 33/1987, Série I de 1987-02-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1987-02-09", refs := [{ act := "DL 103/1980", art := "13", sub := "", ctx := "" }, { act := "DL 262/1986", art := "78", sub := "", ctx := "" }] }
] }

/-- DL 69/1987: Decreto-Lei n.º 69/87 - Diário da República n.º 33/1987, Série I de 1987-02-09. -/
def a163431 : Act := { key := "DL 69/1987", title := "Decreto-Lei n.º 69/87 - Diário da República n.º 33/1987, Série I de 1987-02-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-09", refs := [] }
] }

/-- Decreto 10/1987: DECRETO n.º 10/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 33, de 09.02.1987, Pág. 502 -/
def a163438 : Act := { key := "Decreto 10/1987", title := "DECRETO n.º 10/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 33, de 09.02.1987, Pág. 502", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-09", refs := [] }
] }

/-- Decreto do Governo 10/1987: Decreto do Governo n.º 10/87 - Diário da República n.º 33/1987, Série I de 1987-02-09. -/
def a163441 : Act := { key := "Decreto do Governo 10/1987", title := "Decreto do Governo n.º 10/87 - Diário da República n.º 33/1987, Série I de 1987-02-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-09", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-09", refs := [] }
] }

/-- Portaria 93/1987: Portaria n.º 93/87 - Diário da República n.º 34/1987, Série I de 1987-02-10. -/
def a163445 : Act := { key := "Portaria 93/1987", title := "Portaria n.º 93/87 - Diário da República n.º 34/1987, Série I de 1987-02-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-10", refs := [{ act := "DL 248/1985", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "39", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "33", sub := "", ctx := "decreto" }, { act := "Portaria 93/1987", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "5", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 93/1987", art := "3", sub := "n2", ctx := "decreto" }, { act := "Portaria 93/1987", art := "10", sub := "", ctx := "decreto" }, { act := "Portaria 93/1987", art := "28", sub := "n3", ctx := "decreto" }, { act := "DL 248/1985", art := "15", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 93/1987", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "19", sub := "", ctx := "decreto" }, { act := "Portaria 93/1987", art := "19", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "24", sub := "n1", ctx := "decreto" }, { act := "Portaria 93/1987", art := "24", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "19", sub := "", ctx := "decreto" }, { act := "Portaria 93/1987", art := "3", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "39", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1987-02-10", refs := [{ act := "Portaria 93/1987", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1987-02-10", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1987-02-10", refs := [] }
] }

/-- Decreto 11/1987: DECRETO n.º 11/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 35, de 11.02.1987, Pág. 521 -/
def a163461 : Act := { key := "Decreto 11/1987", title := "DECRETO n.º 11/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 35, de 11.02.1987, Pág. 521", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-11", refs := [{ act := "DL 171/1977", art := "1", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-11", refs := [] }
] }

/-- DL 70/1987: Decreto-Lei n.º 70/87 - Diário da República n.º 35/1987, Série I de 1987-02-11. -/
def a163462 : Act := { key := "DL 70/1987", title := "Decreto-Lei n.º 70/87 - Diário da República n.º 35/1987, Série I de 1987-02-11.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1987-02-11", refs := [] }
] }

/-- DL 71/1987: Decreto-Lei n.º 71/87 - Diário da República n.º 35/1987, Série I de 1987-02-11. -/
def a163463 : Act := { key := "DL 71/1987", title := "Decreto-Lei n.º 71/87 - Diário da República n.º 35/1987, Série I de 1987-02-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1987-02-11", refs := [] }
] }

/-- Portaria 98/1987: Portaria n.º 98/87 - Diário da República n.º 35/1987, Série I de 1987-02-11. -/
def a163467 : Act := { key := "Portaria 98/1987", title := "Portaria n.º 98/87 - Diário da República n.º 35/1987, Série I de 1987-02-11.", articles := [
    { ctx := "decreto", label := "164", status := .inForce, vigor := "1987-02-11", refs := [] },
    { ctx := "decreto", label := "165", status := .inForce, vigor := "1987-02-11", refs := [{ act := "Portaria 98/1987", art := "129", sub := "n1", ctx := "decreto" }, { act := "Portaria 98/1987", art := "130", sub := "", ctx := "decreto" }, { act := "Portaria 98/1987", art := "138", sub := "", ctx := "decreto" }, { act := "Portaria 98/1987", art := "164", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "295", status := .inForce, vigor := "1987-02-11", refs := [] }
] }

/-- Decreto do Governo 11/1987: Decreto do Governo n.º 11/87 - Diário da República n.º 35/1987, Série I de 1987-02-11. -/
def a163468 : Act := { key := "Decreto do Governo 11/1987", title := "Decreto do Governo n.º 11/87 - Diário da República n.º 35/1987, Série I de 1987-02-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-11", refs := [{ act := "DL 171/1977", art := "1", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-11", refs := [] }
] }

/-- DL 72/1987: Decreto-Lei n.º 72/87 - Diário da República n.º 36/1987, Série I de 1987-02-12. -/
def a163470 : Act := { key := "DL 72/1987", title := "Decreto-Lei n.º 72/87 - Diário da República n.º 36/1987, Série I de 1987-02-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-12", refs := [] }
] }

/-- Decreto 12/1987: DECRETO n.º 12/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 36, de 12.02.1987, Pág. 560 -/
def a163479 : Act := { key := "Decreto 12/1987", title := "DECRETO n.º 12/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 36, de 12.02.1987, Pág. 560", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-12", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-12", refs := [] }
] }

/-- Decreto 13/1987: DECRETO n.º 13/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 36, de 12.02.1987, Pág. 563 -/
def a163480 : Act := { key := "Decreto 13/1987", title := "DECRETO n.º 13/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 36, de 12.02.1987, Pág. 563", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-12", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-12", refs := [] }
] }

/-- Decreto do Governo 12/1987: Decreto do Governo n.º 12/87 - Diário da República n.º 36/1987, Série I de 1987-02-12. -/
def a163483 : Act := { key := "Decreto do Governo 12/1987", title := "Decreto do Governo n.º 12/87 - Diário da República n.º 36/1987, Série I de 1987-02-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-12", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-12", refs := [] }
] }

/-- Decreto do Governo 13/1987: Decreto do Governo n.º 13/87 - Diário da República n.º 36/1987, Série I de 1987-02-12. -/
def a163484 : Act := { key := "Decreto do Governo 13/1987", title := "Decreto do Governo n.º 13/87 - Diário da República n.º 36/1987, Série I de 1987-02-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-12", refs := [{ act := "DL 597/1973", art := "20", sub := "n2", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-12", refs := [] }
] }

/-- DL 73/1987: Decreto-Lei n.º 73/87 - Diário da República n.º 37/1987, Série I de 1987-02-13. -/
def a163489 : Act := { key := "DL 73/1987", title := "Decreto-Lei n.º 73/87 - Diário da República n.º 37/1987, Série I de 1987-02-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-13", refs := [] }
] }

/-- DL 74/1987: Decreto-Lei n.º 74/87 - Diário da República n.º 37/1987, Série I de 1987-02-13. -/
def a163490 : Act := { key := "DL 74/1987", title := "Decreto-Lei n.º 74/87 - Diário da República n.º 37/1987, Série I de 1987-02-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-13", refs := [] }
] }

/-- DN 14/1987: Despacho Normativo n.º 14/87 - Diário da República n.º 37/1987, Série I de 1987-02-13. -/
def a163491 : Act := { key := "DN 14/1987", title := "Despacho Normativo n.º 14/87 - Diário da República n.º 37/1987, Série I de 1987-02-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "3", sub := "", ctx := "decreto" }, { act := "DN 14/1987", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "32", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "28", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "7", sub := "n1", ctx := "decreto" }, { act := "DN 14/1987", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "7", sub := "", ctx := "decreto" }, { act := "DN 14/1987", art := "13", sub := "", ctx := "decreto" }, { act := "DN 14/1987", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "41", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DN 14/1987", art := "41", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1987-02-13", refs := [] }
] }

/-- DL 76/1987: Decreto-Lei n.º 76/87 - Diário da República n.º 37/1987, Série I de 1987-02-13. -/
def a163493 : Act := { key := "DL 76/1987", title := "Decreto-Lei n.º 76/87 - Diário da República n.º 37/1987, Série I de 1987-02-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "2", sub := "", ctx := "decreto" }, { act := "DL 76/1987", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "19", sub := "", ctx := "decreto" }, { act := "DL 76/1987", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "19", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "20", sub := "", ctx := "decreto" }, { act := "DL 76/1987", art := "21", sub := "", ctx := "decreto" }, { act := "DL 76/1987", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1987-02-13", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1987-02-13", refs := [{ act := "DL 76/1987", art := "20", sub := "", ctx := "decreto" }] }
] }

/-- DL 77/1987: Decreto-Lei n.º 77/87 - Diário da República n.º 38/1987, Série I de 1987-02-14. -/
def a163497 : Act := { key := "DL 77/1987", title := "Decreto-Lei n.º 77/87 - Diário da República n.º 38/1987, Série I de 1987-02-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-14", refs := [] }
] }

/-- Portaria 105/1987: Portaria n.º 105/87 - Diário da República n.º 38/1987, Série I de 1987-02-14. -/
def a163503 : Act := { key := "Portaria 105/1987", title := "Portaria n.º 105/87 - Diário da República n.º 38/1987, Série I de 1987-02-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-14", refs := [] }
] }

/-- DR 16/1987: Decreto Regulamentar n.º 16/87 - Diário da República n.º 39/1987, Série I de 1987-02-16. -/
def a163507 : Act := { key := "DR 16/1987", title := "Decreto Regulamentar n.º 16/87 - Diário da República n.º 39/1987, Série I de 1987-02-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-16", refs := [{ act := "DL 236/1985", art := "1", sub := "", ctx := "" }, { act := "DL 236/1985", art := "9", sub := "", ctx := "" }, { act := "DR 16/1987", art := "2", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-16", refs := [{ act := "DL 236/1985", art := "3", sub := "", ctx := "" }, { act := "DL 236/1985", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-16", refs := [{ act := "DR 16/1987", art := "3", sub := "", ctx := "decreto" }, { act := "DR 16/1987", art := "2", sub := "n4", ctx := "decreto" }] }
] }

/-- DL 77-A/1987: Decreto-Lei n.º 77-A/87 - Diário da República n.º 39/1987, 1º Suplemento, Série I de 1987-02-16. -/
def a163508 : Act := { key := "DL 77-A/1987", title := "Decreto-Lei n.º 77-A/87 - Diário da República n.º 39/1987, 1º Suplemento, Série I de 1987-02-16.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-16", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-16", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-16", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-16", refs := [] }
] }

/-- DR 17/1987: Decreto Regulamentar n.º 17/87 - Diário da República n.º 41/1987, Série I de 1987-02-18. -/
def a163533 : Act := { key := "DR 17/1987", title := "Decreto Regulamentar n.º 17/87 - Diário da República n.º 41/1987, Série I de 1987-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DL 499/1979", art := "3", sub := "", ctx := "" }, { act := "DL 499/1979", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "16", sub := "", ctx := "decreto" }, { act := "DR 17/1987", art := "29", sub := "n9", ctx := "decreto" }, { act := "DR 17/1987", art := "29", sub := "n10", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DL 499/1979", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DL 499/1979", art := "17", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DL 191-F/1979", art := "2", sub := "n3", ctx := "" }, { act := "DL 191-F/1979", art := "2", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DL 248/1985", art := "15", sub := "n3", ctx := "" }, { act := "DL 248/1985", art := "15", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "39", sub := "n4/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "16", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "16", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 42/1983", art := "104", sub := "n1/a", ctx := "" }, { act := "DR 42/1983", art := "104", sub := "n1/b", ctx := "" }, { act := "DR 42/1983", art := "104", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "27", sub := "n2/a", ctx := "" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "26", sub := "n2", ctx := "" }, { act := "DR 17/1987", art := "26", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "44", sub := "", ctx := "decreto" }, { act := "DR 17/1987", art := "48", sub := "", ctx := "decreto" }, { act := "DR 17/1987", art := "45", sub := "", ctx := "decreto" }, { act := "DR 17/1987", art := "49", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "44", sub := "", ctx := "decreto" }, { act := "DR 17/1987", art := "49", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1987-02-18", refs := [{ act := "DR 17/1987", art := "22", sub := "", ctx := "decreto" }] }
] }

/-- DL 79/1987: Decreto-Lei n.º 79/87 - Diário da República n.º 41/1987, Série I de 1987-02-18. -/
def a163534 : Act := { key := "DL 79/1987", title := "Decreto-Lei n.º 79/87 - Diário da República n.º 41/1987, Série I de 1987-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-18", refs := [] }
] }

/-- DL 79-A/1987: Decreto-Lei n.º 79-A/87 - Diário da República n.º 41/1987, 1º Suplemento, Série I de 1987-02-18. -/
def a163535 : Act := { key := "DL 79-A/1987", title := "Decreto-Lei n.º 79-A/87 - Diário da República n.º 41/1987, 1º Suplemento, Série I de 1987-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "60", status := .revoked, vigor := "1987-02-18", refs := [] },
    { ctx := "decreto", label := "61", status := .revoked, vigor := "1987-02-18", refs := [] }
] }

/-- DL 80/1987: Decreto-Lei n.º 80/87 - Diário da República n.º 42/1987, Série I de 1987-02-19. -/
def a163544 : Act := { key := "DL 80/1987", title := "Decreto-Lei n.º 80/87 - Diário da República n.º 42/1987, Série I de 1987-02-19.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-19", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1987-02-19", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-19", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-19", refs := [] }
] }

/-- DL 81/1987: Decreto-Lei n.º 81/87 - Diário da República n.º 43/1987, Série I de 1987-02-20. -/
def a163554 : Act := { key := "DL 81/1987", title := "Decreto-Lei n.º 81/87 - Diário da República n.º 43/1987, Série I de 1987-02-20.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1987-02-20", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-20", refs := [] }
] }

/-- DL 82/1987: Decreto-Lei n.º 82/87 - Diário da República n.º 43/1987, Série I de 1987-02-20. -/
def a163555 : Act := { key := "DL 82/1987", title := "Decreto-Lei n.º 82/87 - Diário da República n.º 43/1987, Série I de 1987-02-20.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-20", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-20", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-20", refs := [] }
] }

/-- DL 83/1987: Decreto-Lei n.º 83/87 - Diário da República n.º 44/1987, Série I de 1987-02-21. -/
def a163563 : Act := { key := "DL 83/1987", title := "Decreto-Lei n.º 83/87 - Diário da República n.º 44/1987, Série I de 1987-02-21.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1987-02-21", refs := [] }
] }

/-- DRR 5/1987/M: Decreto Regulamentar Regional n.º 5/87/M - Diário da República n.º 44/1987, Série I de 1987-02-21. -/
def a163564 : Act := { key := "DRR 5/1987/M", title := "Decreto Regulamentar Regional n.º 5/87/M - Diário da República n.º 44/1987, Série I de 1987-02-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1987-02-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1987-02-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-21", refs := [] },
    { ctx := "decreto", label := "9-A", status := .inForce, vigor := "1987-02-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1987-02-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1987-02-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1987-02-21", refs := [] }
] }

/-- Decreto 14/1987: DECRETO n.º 14/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 45, de 23.02.1987, Pág. 807 -/
def a163582 : Act := { key := "Decreto 14/1987", title := "DECRETO n.º 14/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 45, de 23.02.1987, Pág. 807", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-23", refs := [] }
] }

/-- Decreto do Governo 14/1987: Decreto do Governo n.º 14/87 - Diário da República n.º 45/1987, Série I de 1987-02-23. -/
def a163585 : Act := { key := "Decreto do Governo 14/1987", title := "Decreto do Governo n.º 14/87 - Diário da República n.º 45/1987, Série I de 1987-02-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-23", refs := [] }
] }

/-- DL 85/1987: Decreto-Lei n.º 85/87 - Diário da República n.º 46/1987, Série I de 1987-02-24. -/
def a163586 : Act := { key := "DL 85/1987", title := "Decreto-Lei n.º 85/87 - Diário da República n.º 46/1987, Série I de 1987-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-24", refs := [] }
] }

/-- DL 84/1987: Decreto-Lei n.º 84/87 - Diário da República n.º 46/1987, Série I de 1987-02-24. -/
def a163589 : Act := { key := "DL 84/1987", title := "Decreto-Lei n.º 84/87 - Diário da República n.º 46/1987, Série I de 1987-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-24", refs := [] }
] }

/-- DL 86/1987: Decreto-Lei n.º 86/87 - Diário da República n.º 47/1987, Série I de 1987-02-25. -/
def a163613 : Act := { key := "DL 86/1987", title := "Decreto-Lei n.º 86/87 - Diário da República n.º 47/1987, Série I de 1987-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-25", refs := [] }
] }

/-- DL 87/1987: Decreto-Lei n.º 87/87 - Diário da República n.º 47/1987, Série I de 1987-02-25. -/
def a163614 : Act := { key := "DL 87/1987", title := "Decreto-Lei n.º 87/87 - Diário da República n.º 47/1987, Série I de 1987-02-25.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1987-02-25", refs := [] }
] }

/-- Decreto 15/1987: DECRETO n.º 15/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 47, de 25.02.1987, Pág. 839 -/
def a163624 : Act := { key := "Decreto 15/1987", title := "DECRETO n.º 15/87 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 47, de 25.02.1987, Pág. 839", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-25", refs := [] }
] }

/-- Decreto do Governo 15/1987: Decreto do Governo n.º 15/87 - Diário da República n.º 47/1987, Série I de 1987-02-25. -/
def a163627 : Act := { key := "Decreto do Governo 15/1987", title := "Decreto do Governo n.º 15/87 - Diário da República n.º 47/1987, Série I de 1987-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1987-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1987-02-25", refs := [] }
] }

/-- DL 88/1987: Decreto-Lei n.º 88/87 - Diário da República n.º 48/1987, Série I de 1987-02-26. -/
def a163629 : Act := { key := "DL 88/1987", title := "Decreto-Lei n.º 88/87 - Diário da República n.º 48/1987, Série I de 1987-02-26.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1987-02-26", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1987-02-26", refs := [] }
] }

end PtLaw.Acts