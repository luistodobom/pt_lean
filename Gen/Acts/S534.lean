import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 210/1990: Decreto-Lei n.º 210/90 - Diário da República n.º 146/1990, Série I de 1990-06-27. -/
def a176068 : Act := { key := "DL 210/1990", title := "Decreto-Lei n.º 210/90 - Diário da República n.º 146/1990, Série I de 1990-06-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-06-27", refs := [] }
] }

/-- DL 211/1990: Decreto-Lei n.º 211/90 - Diário da República n.º 146/1990, Série I de 1990-06-27. -/
def a176069 : Act := { key := "DL 211/1990", title := "Decreto-Lei n.º 211/90 - Diário da República n.º 146/1990, Série I de 1990-06-27.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1990-06-27", refs := [] }
] }

/-- DL 212/1990: Decreto-Lei n.º 212/90 - Diário da República n.º 146/1990, Série I de 1990-06-27. -/
def a176070 : Act := { key := "DL 212/1990", title := "Decreto-Lei n.º 212/90 - Diário da República n.º 146/1990, Série I de 1990-06-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-06-27", refs := [{ act := "DL 498/1988", art := "26", sub := "n8", ctx := "" }, { act := "DL 498/1988", art := "26", sub := "n10", ctx := "" }, { act := "DL 265/1988", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-06-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-06-27", refs := [{ act := "DL 212/1990", art := "4", sub := "n1", ctx := "decreto" }, { act := "DL 212/1990", art := "5", sub := "", ctx := "decreto" }] }
] }

/-- DL 214/1990: Decreto-Lei n.º 214/90 - Diário da República n.º 147/1990, Série I de 1990-06-28. -/
def a176081 : Act := { key := "DL 214/1990", title := "Decreto-Lei n.º 214/90 - Diário da República n.º 147/1990, Série I de 1990-06-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "126", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 214/1990", art := "83", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "102", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "127", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "128", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 214/1990", art := "105", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "129", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 214/1990", art := "56", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "130", status := .revoked, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "131", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 214/1990", art := "82", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "132", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 214/1990", art := "72", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "73", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "133", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "134", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 214/1990", art := "84", sub := "n2", ctx := "decreto" }, { act := "DL 214/1990", art := "84", sub := "n4", ctx := "decreto" }, { act := "DL 214/1990", art := "70", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "71", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "135", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 214/1990", art := "29", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "34", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "52", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "55", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "57", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "59", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "62", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "69", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "77", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "79", sub := "", ctx := "decreto" }, { act := "DL 214/1990", art := "80", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "136", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "137", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-06-28", refs := [] }
] }

/-- DL 213/1990: Decreto-Lei n.º 213/90 - Diário da República n.º 147/1990, Série I de 1990-06-28. -/
def a176082 : Act := { key := "DL 213/1990", title := "Decreto-Lei n.º 213/90 - Diário da República n.º 147/1990, Série I de 1990-06-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 213/1990", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 5-A/1988", art := "38", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-06-28", refs := [] }
] }

/-- DRR 12/1990/M: Decreto Regulamentar Regional n.º 12/90/M - Diário da República n.º 147/1990, Série I de 1990-06-28. -/
def a176083 : Act := { key := "DRR 12/1990/M", title := "Decreto Regulamentar Regional n.º 12/90/M - Diário da República n.º 147/1990, Série I de 1990-06-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DRR 12/1990/M", art := "1", sub := "", ctx := "decreto" }, { act := "DRR 12/1990/M", art := "2", sub := "", ctx := "decreto" }, { act := "DRR 12/1990/M", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1990-06-28", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DL 59/1976", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1990-06-28", refs := [{ act := "DRR 12/1990/M", art := "38", sub := "n1/b", ctx := "" }, { act := "DLR 13/1985/M", art := "27", sub := "n1", ctx := "" }, { act := "DLR 13/1985/M", art := "27", sub := "n2", ctx := "" }, { act := "DLR 13/1985/M", art := "27", sub := "n5", ctx := "" }, { act := "DRR 12/1990/M", art := "34", sub := "n2", ctx := "" }, { act := "DRR 12/1990/M", art := "34", sub := "n3", ctx := "" }] }
] }

/-- DL 215/1990: Decreto-Lei n.º 215/90 - Diário da República n.º 148/1990, Série I de 1990-06-29. -/
def a176092 : Act := { key := "DL 215/1990", title := "Decreto-Lei n.º 215/90 - Diário da República n.º 148/1990, Série I de 1990-06-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-06-29", refs := [] }
] }

/-- Portaria 489/1990: Portaria n.º 489/90 - Diário da República n.º 148/1990, 1º Suplemento, Série I de 1990-06-29. -/
def a176100 : Act := { key := "Portaria 489/1990", title := "Portaria n.º 489/90 - Diário da República n.º 148/1990, 1º Suplemento, Série I de 1990-06-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "9", sub := "n1", ctx := "" }, { act := "DL 354/1988", art := "26", sub := "n1", ctx := "" }, { act := "DL 354/1988", art := "9", sub := "n3", ctx := "" }, { act := "DL 354/1988", art := "9", sub := "n2", ctx := "" }, { act := "Portaria 489/1990", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 71/1979", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "35", sub := "", ctx := "" }, { act := "DL 354/1988", art := "36", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "8", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "8", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 489/1990", art := "8", sub := "n1/b", ctx := "decreto" }, { act := "Portaria 489/1990", art := "8", sub := "n1/c", ctx := "decreto" }, { act := "Portaria 489/1990", art := "19", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "14", sub := "n1", ctx := "decreto" }, { act := "DL 354/1988", art := "27", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "9", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "9", sub := "", ctx := "" }, { act := "Portaria 489/1990", art := "9", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 489/1990", art := "9", sub := "n2", ctx := "decreto" }, { act := "Portaria 489/1990", art := "12", sub := "", ctx := "decreto" }, { act := "Portaria 489/1990", art := "12", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 489/1990", art := "12", sub := "n2", ctx := "decreto" }, { act := "Portaria 489/1990", art := "10", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 489/1990", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "12", sub := "", ctx := "decreto" }, { act := "Portaria 489/1990", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "47", sub := "", ctx := "decreto" }, { act := "DL 354/1988", art := "26", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "24", sub := "", ctx := "" }, { act := "Portaria 489/1990", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "31", sub := "n1", ctx := "decreto" }, { act := "Portaria 489/1990", art := "32", sub := "n1", ctx := "decreto" }, { act := "Portaria 489/1990", art := "10", sub := "n1", ctx := "decreto" }, { act := "Portaria 489/1990", art := "12", sub := "", ctx := "decreto" }, { act := "DL 354/1988", art := "27-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "8", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 489/1990", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "8", sub := "n1/b", ctx := "decreto" }, { act := "Portaria 489/1990", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "31", sub := "", ctx := "decreto" }, { act := "Portaria 489/1990", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "35", sub := "", ctx := "decreto" }, { act := "DL 354/1988", art := "35", sub := "", ctx := "" }, { act := "Portaria 489/1990", art := "30", sub := "n", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1990-06-29", refs := [{ act := "DL 354/1988", art := "34", sub := "", ctx := "" }, { act := "Portaria 489/1990", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Portaria 489/1990", art := "10", sub := "n1", ctx := "decreto" }, { act := "Portaria 489/1990", art := "26", sub := "n4", ctx := "decreto" }] }
] }

/-- Decreto 24/1990: Decreto n.º 24/90 - Diário da República n.º 148/1990, Série I de 1990-06-29. -/
def a176101 : Act := { key := "Decreto 24/1990", title := "Decreto n.º 24/90 - Diário da República n.º 148/1990, Série I de 1990-06-29.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-06-29", refs := [{ act := "Decreto 24/1990", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-06-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-06-29", refs := [] }
] }

/-- Lei 15/1990: Lei n.º 15/90 - Diário da República n.º 149/1990, Série I de 1990-06-30. -/
def a176106 : Act := { key := "Lei 15/1990", title := "Lei n.º 15/90 - Diário da República n.º 149/1990, Série I de 1990-06-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1990-06-30", refs := [] }
] }

/-- DR 17/1990: Decreto Regulamentar n.º 17/90 - Diário da República n.º 149/1990, Série I de 1990-06-30. -/
def a176107 : Act := { key := "DR 17/1990", title := "Decreto Regulamentar n.º 17/90 - Diário da República n.º 149/1990, Série I de 1990-06-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1990-06-30", refs := [] }
] }

/-- Portaria 490/1990: Portaria n.º 490/90 - Diário da República n.º 149/1990, Série I de 1990-06-30. -/
def a176108 : Act := { key := "Portaria 490/1990", title := "Portaria n.º 490/90 - Diário da República n.º 149/1990, Série I de 1990-06-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1990-06-30", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1990-06-30", refs := [] }
] }

/-- DL 216/1990: Decreto-Lei n.º 216/90 - Diário da República n.º 151/1990, Série I de 1990-07-03. -/
def a176145 : Act := { key := "DL 216/1990", title := "Decreto-Lei n.º 216/90 - Diário da República n.º 151/1990, Série I de 1990-07-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1990-07-03", refs := [] }
] }

/-- DL 217/1990: Decreto-Lei n.º 217/90 - Diário da República n.º 151/1990, Série I de 1990-07-03. -/
def a176146 : Act := { key := "DL 217/1990", title := "Decreto-Lei n.º 217/90 - Diário da República n.º 151/1990, Série I de 1990-07-03.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1990-07-03", refs := [] }
] }

/-- DL 218/1990: Decreto-Lei n.º 218/90 - Diário da República n.º 151/1990, Série I de 1990-07-03. -/
def a176147 : Act := { key := "DL 218/1990", title := "Decreto-Lei n.º 218/90 - Diário da República n.º 151/1990, Série I de 1990-07-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-03", refs := [] }
] }

/-- DL 219/1990: Decreto-Lei n.º 219/90 - Diário da República n.º 152/1990, Série I de 1990-07-04. -/
def a176169 : Act := { key := "DL 219/1990", title := "Decreto-Lei n.º 219/90 - Diário da República n.º 152/1990, Série I de 1990-07-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-04", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1990-07-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-04", refs := [] }
] }

/-- Decreto 25/1990: Decreto n.º 25/90 - Diário da República n.º 153/1990, Série I de 1990-07-05. -/
def a176186 : Act := { key := "Decreto 25/1990", title := "Decreto n.º 25/90 - Diário da República n.º 153/1990, Série I de 1990-07-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-05", refs := [{ act := "Decreto 25/1990", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-07-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-07-05", refs := [] }
] }

/-- DL 221/1990: Decreto-Lei n.º 221/90 - Diário da República n.º 155/1990, Série I de 1990-07-07. -/
def a176199 : Act := { key := "DL 221/1990", title := "Decreto-Lei n.º 221/90 - Diário da República n.º 155/1990, Série I de 1990-07-07.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-07", refs := [] }
] }

/-- DL 223/1990: Decreto-Lei n.º 223/90 - Diário da República n.º 155/1990, Série I de 1990-07-07. -/
def a176200 : Act := { key := "DL 223/1990", title := "Decreto-Lei n.º 223/90 - Diário da República n.º 155/1990, Série I de 1990-07-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-07", refs := [] }
] }

/-- DL 220/1990: Decreto-Lei n.º 220/90 - Diário da República n.º 155/1990, Série I de 1990-07-07. -/
def a176201 : Act := { key := "DL 220/1990", title := "Decreto-Lei n.º 220/90 - Diário da República n.º 155/1990, Série I de 1990-07-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-07", refs := [] }
] }

/-- DL 222/1990: Decreto-Lei n.º 222/90 - Diário da República n.º 155/1990, Série I de 1990-07-07. -/
def a176202 : Act := { key := "DL 222/1990", title := "Decreto-Lei n.º 222/90 - Diário da República n.º 155/1990, Série I de 1990-07-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-07", refs := [{ act := "DL 261/1984", art := "1", sub := "f", ctx := "" }] }
] }

/-- DRR 13/1990/M: Decreto Regulamentar Regional n.º 13/90/M - Diário da República n.º 155/1990, Série I de 1990-07-07. -/
def a176203 : Act := { key := "DRR 13/1990/M", title := "Decreto Regulamentar Regional n.º 13/90/M - Diário da República n.º 155/1990, Série I de 1990-07-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1990-07-07", refs := [] }
] }

/-- Decreto 26/1990: Decreto n.º 26/90 - Diário da República n.º 155/1990, Série I de 1990-07-07. -/
def a176209 : Act := { key := "Decreto 26/1990", title := "Decreto n.º 26/90 - Diário da República n.º 155/1990, Série I de 1990-07-07.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1990-07-07", refs := [{ act := "Decreto 26/1990", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1990-07-07", refs := [{ act := "Decreto 26/1990", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1990-07-07", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1990-07-07", refs := [] }
] }

/-- DRR 14/1990/M: Decreto Regulamentar Regional n.º 14/90/M - Diário da República n.º 156/1990, Série I de 1990-07-09. -/
def a176210 : Act := { key := "DRR 14/1990/M", title := "Decreto Regulamentar Regional n.º 14/90/M - Diário da República n.º 156/1990, Série I de 1990-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-09", refs := [] }
] }

/-- DL 224/1990: Decreto-Lei n.º 224/90 - Diário da República n.º 157/1990, Série I de 1990-07-10. -/
def a176221 : Act := { key := "DL 224/1990", title := "Decreto-Lei n.º 224/90 - Diário da República n.º 157/1990, Série I de 1990-07-10.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-10", refs := [{ act := "DL 224/1990", art := "1", sub := "n3", ctx := "decreto" }] }
] }

/-- DL 225/1990: Decreto-Lei n.º 225/90 - Diário da República n.º 157/1990, Série I de 1990-07-10. -/
def a176222 : Act := { key := "DL 225/1990", title := "Decreto-Lei n.º 225/90 - Diário da República n.º 157/1990, Série I de 1990-07-10.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-07-10", refs := [] }
] }

/-- DL 226/1990: Decreto-Lei n.º 226/90 - Diário da República n.º 157/1990, Série I de 1990-07-10. -/
def a176223 : Act := { key := "DL 226/1990", title := "Decreto-Lei n.º 226/90 - Diário da República n.º 157/1990, Série I de 1990-07-10.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1990-07-10", refs := [] }
] }

/-- DL 227/1990: Decreto-Lei n.º 227/90 - Diário da República n.º 157/1990, Série I de 1990-07-10. -/
def a176224 : Act := { key := "DL 227/1990", title := "Decreto-Lei n.º 227/90 - Diário da República n.º 157/1990, Série I de 1990-07-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-10", refs := [] }
] }

/-- DL 228/1990: Decreto-Lei n.º 228/90 - Diário da República n.º 157/1990, Série I de 1990-07-10. -/
def a176225 : Act := { key := "DL 228/1990", title := "Decreto-Lei n.º 228/90 - Diário da República n.º 157/1990, Série I de 1990-07-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-10", refs := [] }
] }

/-- DL 229/1990: Decreto-Lei n.º 229/90 - Diário da República n.º 157/1990, Série I de 1990-07-10. -/
def a176226 : Act := { key := "DL 229/1990", title := "Decreto-Lei n.º 229/90 - Diário da República n.º 157/1990, Série I de 1990-07-10.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1990-07-10", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1990-07-10", refs := [] }
] }

/-- DL 230/1990: Decreto-Lei n.º 230/90 - Diário da República n.º 158/1990, Série I de 1990-07-11. -/
def a176250 : Act := { key := "DL 230/1990", title := "Decreto-Lei n.º 230/90 - Diário da República n.º 158/1990, Série I de 1990-07-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1990-07-11", refs := [] }
] }

/-- DRR 20/1990/A: Decreto Regulamentar Regional n.º 20/90/A - Diário da República n.º 158/1990, Série I de 1990-07-11. -/
def a176251 : Act := { key := "DRR 20/1990/A", title := "Decreto Regulamentar Regional n.º 20/90/A - Diário da República n.º 158/1990, Série I de 1990-07-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DL 794/1976", art := "10", sub := "", ctx := "" }, { act := "DL 794/1976", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DL 794/1976", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DRR 20/1990/A", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-11", refs := [] }
] }

/-- DRR 21/1990/A: Decreto Regulamentar Regional n.º 21/90/A - Diário da República n.º 158/1990, Série I de 1990-07-11. -/
def a176252 : Act := { key := "DRR 21/1990/A", title := "Decreto Regulamentar Regional n.º 21/90/A - Diário da República n.º 158/1990, Série I de 1990-07-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1990-07-11", refs := [] }
] }

/-- Portaria 538/1990: Portaria n.º 538/90 - Diário da República n.º 158/1990, Série I de 1990-07-11. -/
def a176255 : Act := { key := "Portaria 538/1990", title := "Portaria n.º 538/90 - Diário da República n.º 158/1990, Série I de 1990-07-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DR 3/1988", art := "33", sub := "", ctx := "" }, { act := "DR 3/1988", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DR 3/1988", art := "8", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DR 3/1988", art := "10", sub := "", ctx := "" }, { act := "DR 3/1988", art := "10", sub := "n2", ctx := "" }, { act := "DR 3/1988", art := "11", sub := "n1", ctx := "" }, { act := "DR 3/1988", art := "10", sub := "n2/b", ctx := "" }, { act := "DR 3/1988", art := "10", sub := "n2/g", ctx := "" }, { act := "DR 3/1988", art := "10", sub := "n2/i", ctx := "" }, { act := "DR 3/1988", art := "10", sub := "n2/j", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DR 3/1988", art := "13", sub := "n1", ctx := "" }, { act := "DR 3/1988", art := "13", sub := "n2", ctx := "" }, { act := "DR 3/1988", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DL 178/1985", art := "6", sub := "n3", ctx := "" }, { act := "DR 3/1988", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DL 19/1988", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DL 19/1988", art := "9", sub := "", ctx := "" }, { act := "DR 3/1988", art := "32", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1990-07-11", refs := [{ act := "DR 3/1988", art := "20", sub := "d", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1990-07-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1990-07-11", refs := [] }
] }

/-- DRR 22/1990/A: Decreto Regulamentar Regional n.º 22/90/A - Diário da República n.º 159/1990, Série I de 1990-07-12. -/
def a176264 : Act := { key := "DRR 22/1990/A", title := "Decreto Regulamentar Regional n.º 22/90/A - Diário da República n.º 159/1990, Série I de 1990-07-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-12", refs := [] }
] }

/-- DR 18/1990: Decreto Regulamentar n.º 18/90 - Diário da República n.º 160/1990, 2º Suplemento, Série I de 1990-07-13. -/
def a176274 : Act := { key := "DR 18/1990", title := "Decreto Regulamentar n.º 18/90 - Diário da República n.º 160/1990, 2º Suplemento, Série I de 1990-07-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-13", refs := [{ act := "Lei 82-E/2014", art := "55", sub := "n3", ctx := "" }, { act := "Lei 82-E/2014", art := "80", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-13", refs := [{ act := "DR 18/1990", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-13", refs := [{ act := "Lei 82-E/2014", art := "91", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-13", refs := [] }
] }

/-- Decreto 28/1990: Decreto n.º 28/90 - Diário da República n.º 160/1990, Série I de 1990-07-13. -/
def a176279 : Act := { key := "Decreto 28/1990", title := "Decreto n.º 28/90 - Diário da República n.º 160/1990, Série I de 1990-07-13.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-13", refs := [{ act := "Decreto 28/1990", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-07-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-07-13", refs := [] }
] }

/-- DL 231/1990: Decreto-Lei n.º 231/90 - Diário da República n.º 161/1990, Série I de 1990-07-14. -/
def a176286 : Act := { key := "DL 231/1990", title := "Decreto-Lei n.º 231/90 - Diário da República n.º 161/1990, Série I de 1990-07-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-07-14", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1990-07-14", refs := [] }
] }

/-- DL 233/1990: Decreto-Lei n.º 233/90 - Diário da República n.º 162/1990, Série I de 1990-07-16. -/
def a176294 : Act := { key := "DL 233/1990", title := "Decreto-Lei n.º 233/90 - Diário da República n.º 162/1990, Série I de 1990-07-16.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-16", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-16", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-16", refs := [] }
] }

/-- DL 234/1990: Decreto-Lei n.º 234/90 - Diário da República n.º 163/1990, Série I de 1990-07-17. -/
def a176297 : Act := { key := "DL 234/1990", title := "Decreto-Lei n.º 234/90 - Diário da República n.º 163/1990, Série I de 1990-07-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1990-07-17", refs := [] }
] }

/-- DL 235/1990: Decreto-Lei n.º 235/90 - Diário da República n.º 163/1990, Série I de 1990-07-17. -/
def a176298 : Act := { key := "DL 235/1990", title := "Decreto-Lei n.º 235/90 - Diário da República n.º 163/1990, Série I de 1990-07-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1990-07-17", refs := [] }
] }

/-- Decreto 29/1990: Decreto n.º 29/90 - Diário da República n.º 163/1990, Série I de 1990-07-17. -/
def a176307 : Act := { key := "Decreto 29/1990", title := "Decreto n.º 29/90 - Diário da República n.º 163/1990, Série I de 1990-07-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-17", refs := [{ act := "Decreto 46349/1965", art := "19", sub := "", ctx := "" }, { act := "DL 1/1978", art := "1", sub := "n1", ctx := "" }, { act := "DL 1/1978", art := "2", sub := "n1", ctx := "" }, { act := "DL 59/1980", art := "2", sub := "", ctx := "" }, { act := "DL 59/1980", art := "9", sub := "", ctx := "" }, { act := "DL 216/1990", art := "4", sub := "", ctx := "" }] }
] }

/-- Decreto 30/1990: Decreto n.º 30/90 - Diário da República n.º 163/1990, Série I de 1990-07-17. -/
def a176308 : Act := { key := "Decreto 30/1990", title := "Decreto n.º 30/90 - Diário da República n.º 163/1990, Série I de 1990-07-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-17", refs := [] }
] }

/-- Lei 16/1990: Lei n.º 16/90 - Diário da República n.º 166/1990, Série I de 1990-07-20. -/
def a176324 : Act := { key := "Lei 16/1990", title := "Lei n.º 16/90 - Diário da República n.º 166/1990, Série I de 1990-07-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-20", refs := [] }
] }

/-- DL 236/1990: Decreto-Lei n.º 236/90 - Diário da República n.º 166/1990, Série I de 1990-07-20. -/
def a176325 : Act := { key := "DL 236/1990", title := "Decreto-Lei n.º 236/90 - Diário da República n.º 166/1990, Série I de 1990-07-20.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-20", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-20", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-20", refs := [] }
] }

/-- Lei 17/1990: Lei n.º 17/90 - Diário da República n.º 166/1990, Série I de 1990-07-20. -/
def a176338 : Act := { key := "Lei 17/1990", title := "Lei n.º 17/90 - Diário da República n.º 166/1990, Série I de 1990-07-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-20", refs := [] }
] }

/-- DRR 15/1990/M: Decreto Regulamentar Regional n.º 15/90/M - Diário da República n.º 167/1990, Série I de 1990-07-21. -/
def a176340 : Act := { key := "DRR 15/1990/M", title := "Decreto Regulamentar Regional n.º 15/90/M - Diário da República n.º 167/1990, Série I de 1990-07-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-21", refs := [{ act := "DL 459/1988", art := "3", sub := "c", ctx := "" }, { act := "DL 459/1988", art := "3", sub := "f", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-21", refs := [] }
] }

/-- DRR 16/1990/M: Decreto Regulamentar Regional n.º 16/90/M - Diário da República n.º 168/1990, Série I de 1990-07-23. -/
def a176348 : Act := { key := "DRR 16/1990/M", title := "Decreto Regulamentar Regional n.º 16/90/M - Diário da República n.º 168/1990, Série I de 1990-07-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-23", refs := [{ act := "DL 464/1988", art := "3", sub := "e", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-23", refs := [] }
] }

/-- DLR 19/1990/M: Decreto Legislativo Regional n.º 19/90/M - Diário da República n.º 168/1990, Série I de 1990-07-23. -/
def a176350 : Act := { key := "DLR 19/1990/M", title := "Decreto Legislativo Regional n.º 19/90/M - Diário da República n.º 168/1990, Série I de 1990-07-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-23", refs := [{ act := "DLR 19/1990/M", art := "3", sub := "n3", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "6", sub := "n4", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "6", sub := "n5", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "6", sub := "n9", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "20", sub := "n2", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "6", sub := "n3", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "6", sub := "n6", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "16", sub := "n5", ctx := "decreto" }, { act := "DLR 19/1990/M", art := "17", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-23", refs := [{ act := "DL 69/1990", art := "10", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-23", refs := [{ act := "DLR 19/1990/M", art := "14", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-23", refs := [{ act := "DL 69/1990", art := "16", sub := "n2/b", ctx := "" }, { act := "DL 69/1990", art := "16", sub := "n2/c", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-23", refs := [{ act := "DL 69/1990", art := "21", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-23", refs := [] }
] }

/-- Lei 18/1990: Lei n.º 18/90 - Diário da República n.º 169/1990, Série I de 1990-07-24. -/
def a176354 : Act := { key := "Lei 18/1990", title := "Lei n.º 18/90 - Diário da República n.º 169/1990, Série I de 1990-07-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-24", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1990-07-24", refs := [{ act := "Lei 18/1990", art := "16", sub := "", ctx := "decreto" }] }
] }

/-- DL 237/1990: Decreto-Lei n.º 237/90 - Diário da República n.º 169/1990, Série I de 1990-07-24. -/
def a176355 : Act := { key := "DL 237/1990", title := "Decreto-Lei n.º 237/90 - Diário da República n.º 169/1990, Série I de 1990-07-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-24", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-24", refs := [] }
] }

/-- DL 238/1990: Decreto-Lei n.º 238/90 - Diário da República n.º 169/1990, Série I de 1990-07-24. -/
def a176360 : Act := { key := "DL 238/1990", title := "Decreto-Lei n.º 238/90 - Diário da República n.º 169/1990, Série I de 1990-07-24.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1990-07-24", refs := [] },
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-24", refs := [] }
] }

/-- Lei 19/1990: Lei n.º 19/90 - Diário da República n.º 170/1990, 1º Suplemento, Série I de 1990-07-25. -/
def a176384 : Act := { key := "Lei 19/1990", title := "Lei n.º 19/90 - Diário da República n.º 170/1990, 1º Suplemento, Série I de 1990-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-25", refs := [] }
] }

/-- DR 19/1990: Decreto Regulamentar n.º 19/90 - Diário da República n.º 170/1990, Série I de 1990-07-25. -/
def a176385 : Act := { key := "DR 19/1990", title := "Decreto Regulamentar n.º 19/90 - Diário da República n.º 170/1990, Série I de 1990-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-25", refs := [{ act := "DL 498/1988", art := "29", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-25", refs := [] }
] }

/-- DR 20/1990: Decreto Regulamentar n.º 20/90 - Diário da República n.º 170/1990, Série I de 1990-07-25. -/
def a176386 : Act := { key := "DR 20/1990", title := "Decreto Regulamentar n.º 20/90 - Diário da República n.º 170/1990, Série I de 1990-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-25", refs := [{ act := "DL 206/1989", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-07-25", refs := [{ act := "DR 20/1990", art := "5", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 239/1990: Decreto-Lei n.º 239/90 - Diário da República n.º 170/1990, Série I de 1990-07-25. -/
def a176387 : Act := { key := "DL 239/1990", title := "Decreto-Lei n.º 239/90 - Diário da República n.º 170/1990, Série I de 1990-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1990-07-25", refs := [] }
] }

/-- DL 240/1990: Decreto-Lei n.º 240/90 - Diário da República n.º 170/1990, Série I de 1990-07-25. -/
def a176388 : Act := { key := "DL 240/1990", title := "Decreto-Lei n.º 240/90 - Diário da República n.º 170/1990, Série I de 1990-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-25", refs := [{ act := "DL 240/1990", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-25", refs := [{ act := "DL 240/1990", art := "3", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1990-07-25", refs := [{ act := "DL 240/1990", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1990-07-25", refs := [] }
] }

/-- DL 241/1990: Decreto-Lei n.º 241/90 - Diário da República n.º 170/1990, Série I de 1990-07-25. -/
def a176389 : Act := { key := "DL 241/1990", title := "Decreto-Lei n.º 241/90 - Diário da República n.º 170/1990, Série I de 1990-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-25", refs := [{ act := "DL 241/1990", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 583/1990: Portaria n.º 583/90 - Diário da República n.º 170/1990, Série I de 1990-07-25. -/
def a176390 : Act := { key := "Portaria 583/1990", title := "Portaria n.º 583/90 - Diário da República n.º 170/1990, Série I de 1990-07-25.", articles := [
    { ctx := "anexo", label := "1", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "27", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "28", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "29", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "30", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "31", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "32", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "33", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "34", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "35", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "36", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "37", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "38", status := .revoked, vigor := "1990-07-25", refs := [] },
    { ctx := "anexo", label := "39", status := .revoked, vigor := "1990-07-25", refs := [] }
] }

/-- Decreto 31/1990: Decreto n.º 31/90 - Diário da República n.º 170/1990, Série I de 1990-07-25. -/
def a176392 : Act := { key := "Decreto 31/1990", title := "Decreto n.º 31/90 - Diário da República n.º 170/1990, Série I de 1990-07-25.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1990-07-25", refs := [{ act := "Decreto 31/1990", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto 31/1990", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1990-07-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1990-07-25", refs := [] }
] }

end PtLaw.Acts