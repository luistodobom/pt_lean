import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Decreto 37/1981: Decreto n.º 37/81 - Diário da República n.º 64/1981, Série I de 1981-03-18. -/
def a139595 : Act := { key := "Decreto 37/1981", title := "Decreto n.º 37/81 - Diário da República n.º 64/1981, Série I de 1981-03-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "8", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 37/1981", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 37/1981", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 37/1981", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "8", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 37/1981", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "16", sub := "", ctx := "decreto" }, { act := "Decreto 37/1981", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "23", sub := "", ctx := "decreto" }, { act := "Decreto 37/1981", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1981-03-18", refs := [{ act := "Decreto 37/1981", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 37/1981", art := "12", sub := "", ctx := "decreto" }] }
] }

/-- DL 50/1981: Decreto-Lei n.º 50/81 - Diário da República n.º 64/1981, Série I de 1981-03-18. -/
def a139596 : Act := { key := "DL 50/1981", title := "Decreto-Lei n.º 50/81 - Diário da República n.º 64/1981, Série I de 1981-03-18.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1981-03-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-03-18", refs := [] }
] }

/-- DRR 21/1981/A: Decreto Regulamentar Regional n.º 21/81/A - Diário da República n.º 65/1981, Série I de 1981-03-19. -/
def a139603 : Act := { key := "DRR 21/1981/A", title := "Decreto Regulamentar Regional n.º 21/81/A - Diário da República n.º 65/1981, Série I de 1981-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-19", refs := [{ act := "DRR 21/1981/A", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DRR 5/1981/M: Decreto Regulamentar Regional n.º 5/81/M - Diário da República n.º 67/1981, Série I de 1981-03-21. -/
def a139623 : Act := { key := "DRR 5/1981/M", title := "Decreto Regulamentar Regional n.º 5/81/M - Diário da República n.º 67/1981, Série I de 1981-03-21.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-03-21", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-03-21", refs := [] }
] }

/-- DRg 1/1981/A: Decreto Regional n.º 1/81/A - Diário da República n.º 68/1981, 1º Suplemento, Série I de 1981-03-23. -/
def a139635 : Act := { key := "DRg 1/1981/A", title := "Decreto Regional n.º 1/81/A - Diário da República n.º 68/1981, 1º Suplemento, Série I de 1981-03-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-03-23", refs := [{ act := "DRg 1/1981/A", art := "2", sub := "n1", ctx := "decreto" }, { act := "DRg 1/1981/A", art := "2", sub := "n3", ctx := "decreto" }, { act := "DRg 1/1981/A", art := "2", sub := "n2", ctx := "decreto" }, { act := "DRg 1/1981/A", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-03-23", refs := [{ act := "DRg 1/1981/A", art := "9", sub := "n1", ctx := "decreto" }, { act := "DRg 1/1981/A", art := "9", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1981-03-23", refs := [{ act := "DRg 1/1981/A", art := "23", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1981-03-23", refs := [] }
] }

/-- DL 51/1981: Decreto-Lei n.º 51/81 - Diário da República n.º 68/1981, Série I de 1981-03-23. -/
def a139636 : Act := { key := "DL 51/1981", title := "Decreto-Lei n.º 51/81 - Diário da República n.º 68/1981, Série I de 1981-03-23.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-03-23", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-03-23", refs := [] }
] }

/-- DRg 2/1981/M: Decreto Regional n.º 2/81/M - Diário da República n.º 69/1981, Série I de 1981-03-24. -/
def a139647 : Act := { key := "DRg 2/1981/M", title := "Decreto Regional n.º 2/81/M - Diário da República n.º 69/1981, Série I de 1981-03-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-03-24", refs := [] }
] }

/-- DL 52/1981: Decreto-Lei n.º 52/81 - Diário da República n.º 69/1981, Série I de 1981-03-24. -/
def a139648 : Act := { key := "DL 52/1981", title := "Decreto-Lei n.º 52/81 - Diário da República n.º 69/1981, Série I de 1981-03-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-03-24", refs := [] }
] }

/-- DR 11/1981: Decreto Regulamentar n.º 11/81 - Diário da República n.º 70/1981, Série I de 1981-03-25. -/
def a139657 : Act := { key := "DR 11/1981", title := "Decreto Regulamentar n.º 11/81 - Diário da República n.º 70/1981, Série I de 1981-03-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-03-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-03-25", refs := [{ act := "DR 11/1981", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 293/1981: Portaria n.º 293/81 - Diário da República n.º 71/1981, Série I de 1981-03-26. -/
def a139659 : Act := { key := "Portaria 293/1981", title := "Portaria n.º 293/81 - Diário da República n.º 71/1981, Série I de 1981-03-26.", articles := [
    { ctx := "decreto", label := "113", status := .inForce, vigor := "1981-03-26", refs := [] }
] }

/-- DL 53/1981: Decreto-Lei n.º 53/81 - Diário da República n.º 72/1981, Série I de 1981-03-27. -/
def a139669 : Act := { key := "DL 53/1981", title := "Decreto-Lei n.º 53/81 - Diário da República n.º 72/1981, Série I de 1981-03-27.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1981-03-27", refs := [] }
] }

/-- DL 54/1981: Decreto-Lei n.º 54/81 - Diário da República n.º 72/1981, Série I de 1981-03-27. -/
def a139670 : Act := { key := "DL 54/1981", title := "Decreto-Lei n.º 54/81 - Diário da República n.º 72/1981, Série I de 1981-03-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1981-03-27", refs := [] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1981-03-27", refs := [] }
] }

/-- DR 12/1981: Decreto Regulamentar n.º 12/81 - Diário da República n.º 72/1981, Série I de 1981-03-27. -/
def a139671 : Act := { key := "DR 12/1981", title := "Decreto Regulamentar n.º 12/81 - Diário da República n.º 72/1981, Série I de 1981-03-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-03-27", refs := [] }
] }

/-- Decreto 39/1981: Decreto n.º 39/81 - Diário da República n.º 72/1981, Série I de 1981-03-27. -/
def a139683 : Act := { key := "Decreto 39/1981", title := "Decreto n.º 39/81 - Diário da República n.º 72/1981, Série I de 1981-03-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-03-27", refs := [{ act := "DL 47084/1966", art := "3", sub := "a", ctx := "" }] }
] }

/-- DL 54-A/1981: Decreto-Lei n.º 54-A/81 - Diário da República n.º 74/1981, 1º Suplemento, Série I de 1981-03-30. -/
def a139704 : Act := { key := "DL 54-A/1981", title := "Decreto-Lei n.º 54-A/81 - Diário da República n.º 74/1981, 1º Suplemento, Série I de 1981-03-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-03-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-03-30", refs := [] }
] }

/-- DL 55/1981: Decreto-Lei n.º 55/81 - Diário da República n.º 75/1981, Série I de 1981-03-31. -/
def a139707 : Act := { key := "DL 55/1981", title := "Decreto-Lei n.º 55/81 - Diário da República n.º 75/1981, Série I de 1981-03-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-03-31", refs := [] }
] }

/-- DL 57/1981: Decreto-Lei n.º 57/81 - Diário da República n.º 75/1981, Série I de 1981-03-31. -/
def a139708 : Act := { key := "DL 57/1981", title := "Decreto-Lei n.º 57/81 - Diário da República n.º 75/1981, Série I de 1981-03-31.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1981-03-31", refs := [] }
] }

/-- DRR 6/1981/M: Decreto Regulamentar Regional n.º 6/81/M - Diário da República n.º 75/1981, Série I de 1981-03-31. -/
def a139709 : Act := { key := "DRR 6/1981/M", title := "Decreto Regulamentar Regional n.º 6/81/M - Diário da República n.º 75/1981, Série I de 1981-03-31.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1981-03-31", refs := [] }
] }

/-- DRR 7/1981/M: Decreto Regulamentar Regional n.º 7/81/M - Diário da República n.º 75/1981, Série I de 1981-03-31. -/
def a139710 : Act := { key := "DRR 7/1981/M", title := "Decreto Regulamentar Regional n.º 7/81/M - Diário da República n.º 75/1981, Série I de 1981-03-31.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1981-03-31", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1981-03-31", refs := [] }
] }

/-- Decreto 40/1981: Decreto n.º 40/81 - Diário da República n.º 76/1981, Série I de 1981-04-01. -/
def a139738 : Act := { key := "Decreto 40/1981", title := "Decreto n.º 40/81 - Diário da República n.º 76/1981, Série I de 1981-04-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1981-04-01", refs := [] }
] }

/-- DL 58/1981: Decreto-Lei n.º 58/81 - Diário da República n.º 76/1981, Série I de 1981-04-01. -/
def a139739 : Act := { key := "DL 58/1981", title := "Decreto-Lei n.º 58/81 - Diário da República n.º 76/1981, Série I de 1981-04-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-01", refs := [] }
] }

/-- DL 59/1981: Decreto-Lei n.º 59/81 - Diário da República n.º 76/1981, Série I de 1981-04-01. -/
def a139740 : Act := { key := "DL 59/1981", title := "Decreto-Lei n.º 59/81 - Diário da República n.º 76/1981, Série I de 1981-04-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-01", refs := [] }
] }

/-- Decreto 43/1981: Decreto n.º 43/81 - Diário da República n.º 77/1981, Série I de 1981-04-02. -/
def a139743 : Act := { key := "Decreto 43/1981", title := "Decreto n.º 43/81 - Diário da República n.º 77/1981, Série I de 1981-04-02.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-02", refs := [] }
] }

/-- DRg 2/1981/A: Decreto Regional n.º 2/81/A - Diário da República n.º 77/1981, Série I de 1981-04-02. -/
def a139746 : Act := { key := "DRg 2/1981/A", title := "Decreto Regional n.º 2/81/A - Diário da República n.º 77/1981, Série I de 1981-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-02", refs := [] }
] }

/-- DL 60/1981: Decreto-Lei n.º 60/81 - Diário da República n.º 77/1981, Série I de 1981-04-02. -/
def a139747 : Act := { key := "DL 60/1981", title := "Decreto-Lei n.º 60/81 - Diário da República n.º 77/1981, Série I de 1981-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-02", refs := [] }
] }

/-- DL 62/1981: Decreto-Lei n.º 62/81 - Diário da República n.º 77/1981, Série I de 1981-04-02. -/
def a139748 : Act := { key := "DL 62/1981", title := "Decreto-Lei n.º 62/81 - Diário da República n.º 77/1981, Série I de 1981-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-02", refs := [] }
] }

/-- DL 61/1981: Decreto-Lei n.º 61/81 - Diário da República n.º 77/1981, Série I de 1981-04-02. -/
def a139754 : Act := { key := "DL 61/1981", title := "Decreto-Lei n.º 61/81 - Diário da República n.º 77/1981, Série I de 1981-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-02", refs := [] }
] }

/-- Decreto 42/1981: Decreto n.º 42/81 - Diário da República n.º 77/1981, Série I de 1981-04-02. -/
def a139755 : Act := { key := "Decreto 42/1981", title := "Decreto n.º 42/81 - Diário da República n.º 77/1981, Série I de 1981-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-02", refs := [{ act := "Decreto 42/1981", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 42/1981", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 44/1981: Decreto n.º 44/81 - Diário da República n.º 78/1981, Série I de 1981-04-03. -/
def a139776 : Act := { key := "Decreto 44/1981", title := "Decreto n.º 44/81 - Diário da República n.º 78/1981, Série I de 1981-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-03", refs := [] }
] }

/-- DL 63/1981: Decreto-Lei n.º 63/81 - Diário da República n.º 78/1981, Série I de 1981-04-03. -/
def a139778 : Act := { key := "DL 63/1981", title := "Decreto-Lei n.º 63/81 - Diário da República n.º 78/1981, Série I de 1981-04-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-03", refs := [] }
] }

/-- DL 64/1981: Decreto-Lei n.º 64/81 - Diário da República n.º 78/1981, Série I de 1981-04-03. -/
def a139779 : Act := { key := "DL 64/1981", title := "Decreto-Lei n.º 64/81 - Diário da República n.º 78/1981, Série I de 1981-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-03", refs := [] }
] }

/-- DL 65/1981: Decreto-Lei n.º 65/81 - Diário da República n.º 78/1981, Série I de 1981-04-03. -/
def a139780 : Act := { key := "DL 65/1981", title := "Decreto-Lei n.º 65/81 - Diário da República n.º 78/1981, Série I de 1981-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-03", refs := [{ act := "DL 65/1981", art := "2", sub := "", ctx := "decreto" }, { act := "DL 65/1981", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-03", refs := [] }
] }

/-- Decreto 45/1981: Decreto n.º 45/81 - Diário da República n.º 79/1981, Série I de 1981-04-04. -/
def a139783 : Act := { key := "Decreto 45/1981", title := "Decreto n.º 45/81 - Diário da República n.º 79/1981, Série I de 1981-04-04.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-04", refs := [] }
] }

/-- DRg 3/1981/A: Decreto Regional n.º 3/81/A - Diário da República n.º 79/1981, Série I de 1981-04-04. -/
def a139785 : Act := { key := "DRg 3/1981/A", title := "Decreto Regional n.º 3/81/A - Diário da República n.º 79/1981, Série I de 1981-04-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-04", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-04", refs := [] }
] }

/-- DL 66/1981: Decreto-Lei n.º 66/81 - Diário da República n.º 79/1981, Série I de 1981-04-04. -/
def a139788 : Act := { key := "DL 66/1981", title := "Decreto-Lei n.º 66/81 - Diário da República n.º 79/1981, Série I de 1981-04-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-04", refs := [{ act := "DL 254/1979", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-04", refs := [] }
] }

/-- DRR 22/1981/A: Decreto Regulamentar Regional n.º 22/81/A - Diário da República n.º 80/1981, Série I de 1981-04-06. -/
def a139799 : Act := { key := "DRR 22/1981/A", title := "Decreto Regulamentar Regional n.º 22/81/A - Diário da República n.º 80/1981, Série I de 1981-04-06.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-06", refs := [] }
] }

/-- DRg 3/1981/M: Decreto Regional n.º 3/81/M - Diário da República n.º 80/1981, 1º Suplemento, Série I de 1981-04-06. -/
def a139801 : Act := { key := "DRg 3/1981/M", title := "Decreto Regional n.º 3/81/M - Diário da República n.º 80/1981, 1º Suplemento, Série I de 1981-04-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DL 48/1995", art := "453", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DL 47344/1966", art := "747", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DL 47344/1966", art := "748", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "23", sub := "", ctx := "" }, { act := "DRg 3/1981/M", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "17", sub := "n9", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DL 135/1978", art := "2", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "2", sub := "", ctx := "decreto" }, { act := "DRg 3/1981/M", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DL 124/1977", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "22", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DRg 3/1981/M", art := "20", sub := "", ctx := "decreto" }] }
] }

/-- DL 67/1981: Decreto-Lei n.º 67/81 - Diário da República n.º 80/1981, Série I de 1981-04-06. -/
def a139802 : Act := { key := "DL 67/1981", title := "Decreto-Lei n.º 67/81 - Diário da República n.º 80/1981, Série I de 1981-04-06.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-04-06", refs := [{ act := "DL 67/1981", art := "10", sub := "", ctx := "decreto" }, { act := "DL 67/1981", art := "11", sub := "", ctx := "decreto" }] }
] }

/-- DL 69/1981: Decreto-Lei n.º 69/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139827 : Act := { key := "DL 69/1981", title := "Decreto-Lei n.º 69/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-04-07", refs := [] }
] }

/-- DL 70/1981: Decreto-Lei n.º 70/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139828 : Act := { key := "DL 70/1981", title := "Decreto-Lei n.º 70/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-07", refs := [] }
] }

/-- DL 71/1981: Decreto-Lei n.º 71/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139829 : Act := { key := "DL 71/1981", title := "Decreto-Lei n.º 71/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-07", refs := [] }
] }

/-- DL 72/1981: Decreto-Lei n.º 72/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139830 : Act := { key := "DL 72/1981", title := "Decreto-Lei n.º 72/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-07", refs := [{ act := "DL 264/1978", art := "2", sub := "", ctx := "" }, { act := "DL 264/1978", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-04-07", refs := [{ act := "DL 72/1981", art := "4", sub := "c", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-04-07", refs := [{ act := "DL 72/1981", art := "10", sub := "n1", ctx := "decreto" }, { act := "DL 72/1981", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-04-07", refs := [{ act := "DL 72/1981", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1981-04-07", refs := [] }
] }

/-- DL 73/1981: Decreto-Lei n.º 73/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139831 : Act := { key := "DL 73/1981", title := "Decreto-Lei n.º 73/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-04-07", refs := [{ act := "DL 191-F/1979", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1981-04-07", refs := [{ act := "DL 73/1981", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1981-04-07", refs := [{ act := "DL 73/1981", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1981-04-07", refs := [] }
] }

/-- DR 13/1981: Decreto Regulamentar n.º 13/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139832 : Act := { key := "DR 13/1981", title := "Decreto Regulamentar n.º 13/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-07", refs := [] }
] }

/-- DR 14/1981: Decreto Regulamentar n.º 14/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139833 : Act := { key := "DR 14/1981", title := "Decreto Regulamentar n.º 14/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1981-04-07", refs := [] }
] }

/-- DL 68/1981: Decreto-Lei n.º 68/81 - Diário da República n.º 81/1981, Série I de 1981-04-07. -/
def a139837 : Act := { key := "DL 68/1981", title := "Decreto-Lei n.º 68/81 - Diário da República n.º 81/1981, Série I de 1981-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-07", refs := [] }
] }

/-- Decreto 46/1981: Decreto n.º 46/81 - Diário da República n.º 82/1981, Série I de 1981-04-08. -/
def a139847 : Act := { key := "Decreto 46/1981", title := "Decreto n.º 46/81 - Diário da República n.º 82/1981, Série I de 1981-04-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-08", refs := [] }
] }

/-- DRR 23/1981/A: Decreto Regulamentar Regional n.º 23/81/A - Diário da República n.º 82/1981, Série I de 1981-04-08. -/
def a139848 : Act := { key := "DRR 23/1981/A", title := "Decreto Regulamentar Regional n.º 23/81/A - Diário da República n.º 82/1981, Série I de 1981-04-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-04-08", refs := [{ act := "DRR 23/1981/A", art := "13", sub := "n3/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1981-04-08", refs := [{ act := "DRR 23/1981/A", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1981-04-08", refs := [{ act := "DRR 23/1981/A", art := "19", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1981-04-08", refs := [] }
] }

/-- Decreto 47/1981: Decreto n.º 47/81 - Diário da República n.º 82/1981, Série I de 1981-04-08. -/
def a139849 : Act := { key := "Decreto 47/1981", title := "Decreto n.º 47/81 - Diário da República n.º 82/1981, Série I de 1981-04-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-08", refs := [] }
] }

/-- DRR 8/1981/M: Decreto Regulamentar Regional n.º 8/81/M - Diário da República n.º 83/1981, Série I de 1981-04-09. -/
def a139856 : Act := { key := "DRR 8/1981/M", title := "Decreto Regulamentar Regional n.º 8/81/M - Diário da República n.º 83/1981, Série I de 1981-04-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-09", refs := [{ act := "DRR 3/1981/M", art := "27", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-09", refs := [{ act := "DRR 3/1981/M", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-09", refs := [] }
] }

/-- DR 15/1981: Decreto Regulamentar n.º 15/81 - Diário da República n.º 83/1981, Série I de 1981-04-09. -/
def a139857 : Act := { key := "DR 15/1981", title := "Decreto Regulamentar n.º 15/81 - Diário da República n.º 83/1981, Série I de 1981-04-09.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1981-04-09", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1981-04-09", refs := [] }
] }

/-- DL 74/1981: Decreto-Lei n.º 74/81 - Diário da República n.º 84/1981, Série I de 1981-04-10. -/
def a139876 : Act := { key := "DL 74/1981", title := "Decreto-Lei n.º 74/81 - Diário da República n.º 84/1981, Série I de 1981-04-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 74/1981", art := "9", sub := "n1/a", ctx := "decreto" }, { act := "DL 74/1981", art := "12", sub := "", ctx := "decreto" }, { act := "DL 74/1981", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 74/1981", art := "13", sub := "", ctx := "decreto" }, { act := "DL 74/1981", art := "6", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 74/1981", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 134/1978", art := "17-B", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "20-A", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "20-B", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "20-C", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 74/1981", art := "20-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20-D", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "20-E", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 74/1981", art := "32", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "11-A", status := .inForce, vigor := "1981-04-10", refs := [] },
    { ctx := "decreto", label := "17-A", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 74/1981", art := "11-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17-B", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 35/1977", art := "9", sub := "n1/b", ctx := "" }, { act := "DL 35/1977", art := "12", sub := "", ctx := "" }, { act := "DL 35/1977", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17-C", status := .inForce, vigor := "1981-04-10", refs := [{ act := "DL 74/1981", art := "17-B", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-10", refs := [] }
] }

/-- Portaria 337/1981: Portaria n.º 337/81 - Diário da República n.º 84/1981, Série I de 1981-04-10. -/
def a139878 : Act := { key := "Portaria 337/1981", title := "Portaria n.º 337/81 - Diário da República n.º 84/1981, Série I de 1981-04-10.", articles := [
    { ctx := "decreto", label := "124", status := .inForce, vigor := "1981-04-10", refs := [] }
] }

/-- DL 75/1981: Decreto-Lei n.º 75/81 - Diário da República n.º 85/1981, Série I de 1981-04-11. -/
def a139888 : Act := { key := "DL 75/1981", title := "Decreto-Lei n.º 75/81 - Diário da República n.º 85/1981, Série I de 1981-04-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-11", refs := [] }
] }

/-- Assento 1/1981: Assento n.º 1/81 - Diário da República n.º 86/1981, Série I de 1981-04-13. -/
def a139896 : Act := { key := "Assento 1/1981", title := "Assento n.º 1/81 - Diário da República n.º 86/1981, Série I de 1981-04-13.", articles := [
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1981-04-13", refs := [{ act := "Assento 1/1981", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1981-04-13", refs := [{ act := "Assento 1/1981", art := "21", sub := "", ctx := "" }, { act := "Assento 1/1981", art := "22", sub := "", ctx := "" }, { act := "Assento 1/1981", art := "40", sub := "", ctx := "decreto" }, { act := "DL 48/1995", art := "29", sub := "n5", ctx := "" }] }
] }

/-- DRR 24/1981/A: Decreto Regulamentar Regional n.º 24/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15. -/
def a139907 : Act := { key := "DRR 24/1981/A", title := "Decreto Regulamentar Regional n.º 24/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-15", refs := [] }
] }

/-- DRR 25/1981/A: Decreto Regulamentar Regional n.º 25/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15. -/
def a139908 : Act := { key := "DRR 25/1981/A", title := "Decreto Regulamentar Regional n.º 25/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-15", refs := [{ act := "DRR 25/1981/A", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-15", refs := [{ act := "DL 191-C/1979", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1981-04-15", refs := [] }
] }

/-- DRg 4/1981/A: Decreto Regional n.º 4/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15. -/
def a139910 : Act := { key := "DRg 4/1981/A", title := "Decreto Regional n.º 4/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1981-04-15", refs := [] }
] }

/-- DRg 5/1981/A: Decreto Regional n.º 5/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15. -/
def a139911 : Act := { key := "DRg 5/1981/A", title := "Decreto Regional n.º 5/81/A - Diário da República n.º 88/1981, Série I de 1981-04-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1981-04-15", refs := [] }
] }

/-- DRg 4/1981/M: Decreto Regional n.º 4/81/M - Diário da República n.º 88/1981, Série I de 1981-04-15. -/
def a139912 : Act := { key := "DRg 4/1981/M", title := "Decreto Regional n.º 4/81/M - Diário da República n.º 88/1981, Série I de 1981-04-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1981-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1981-04-15", refs := [] }
] }

end PtLaw.Acts