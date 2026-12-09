import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DLR 14/2025/A: Decreto Legislativo Regional n.º 14/2025/A - Diário da República n.º 58/2025, Série I de 2025-03-24 -/
def a272247 : Act := { key := "DLR 14/2025/A", title := "Decreto Legislativo Regional n.º 14/2025/A - Diário da República n.º 58/2025, Série I de 2025-03-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 6/2015/A", art := "33", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "12", sub := "n5", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "12", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "12", sub := "n4", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "8", sub := "n1", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "10", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "15", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "8", sub := "n1/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "11", sub := "n3", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "8", sub := "n1/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "15", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "10", sub := "n3/n", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "15", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "19", sub := "n2", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "19", sub := "n3", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "6", sub := "n3", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "6", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "6", sub := "n3", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "6", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "15", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "34", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "15", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "6", sub := "n2", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "16", sub := "n1", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "15", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "3", sub := "n2", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "31", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "20", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "22", sub := "n1", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "22", sub := "n2", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "22", sub := "n3", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "17", sub := "n1", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "17", sub := "n2", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "17", sub := "n3", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "23", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "16", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "3", sub := "n2", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "31", sub := "", ctx := "anexo" }, { act := "DLR 14/2025/A", art := "23", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "31", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo5", label := "1", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "2", sub := "", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "2", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo5", label := "3", status := .inForce, vigor := "2025-03-24", refs := [] },
    { ctx := "anexo6", label := "1", status := .inForce, vigor := "2025-03-24", refs := [{ act := "DLR 14/2025/A", art := "17", sub := "n2", ctx := "" }] },
    { ctx := "anexo6", label := "2", status := .inForce, vigor := "2025-03-24", refs := [] }
] }

/-- DL 38/2025: Decreto-Lei n.º 38/2025 - Diário da República n.º 59/2025, Série I de 2025-03-25 -/
def a272256 : Act := { key := "DL 38/2025", title := "Decreto-Lei n.º 38/2025 - Diário da República n.º 59/2025, Série I de 2025-03-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "12", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "18", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "9", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "12", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "11", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "13", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "9", sub := "n1", ctx := "decreto" }, { act := "DL 38/2025", art := "9", sub := "n3", ctx := "decreto" }, { act := "DL 38/2025", art := "9", sub := "n5", ctx := "decreto" }, { act := "DL 38/2025", art := "9", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "12", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "15", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "12", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "12", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2025-03-25", refs := [{ act := "DL 38/2025", art := "9", sub := "n6", ctx := "decreto" }, { act := "DL 38/2025", art := "17", sub := "n1", ctx := "decreto" }, { act := "DL 38/2025", art := "12", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "13", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "15", sub := "", ctx := "decreto" }, { act := "DL 38/2025", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2025-03-25", refs := [] }
] }

/-- DL 39/2025: Decreto-Lei n.º 39/2025 - Diário da República n.º 59/2025, Série I de 2025-03-25 -/
def a272257 : Act := { key := "DL 39/2025", title := "Decreto-Lei n.º 39/2025 - Diário da República n.º 59/2025, Série I de 2025-03-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-25", refs := [] }
] }

/-- DL 40/2025: Decreto-Lei n.º 40/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26 -/
def a272264 : Act := { key := "DL 40/2025", title := "Decreto-Lei n.º 40/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 322/1990", art := "56-A", sub := "", ctx := "" }, { act := "DL 187/2007", art := "91-A", sub := "", ctx := "" }] }
] }

/-- DL 41/2025: Decreto-Lei n.º 41/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26 -/
def a272265 : Act := { key := "DL 41/2025", title := "Decreto-Lei n.º 41/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 98/2007", art := "4", sub := "", ctx := "" }, { act := "DL 98/2007", art := "4-A", sub := "", ctx := "" }, { act := "DL 98/2007", art := "4-B", sub := "", ctx := "" }, { act := "DL 98/2007", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "4-A", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "4-B", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "4", sub := "", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "4-C", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "5", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "9-A", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "4", sub := "n1/a", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "2", sub := "f", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/e", ctx := "anexo" }, { act := "DL 41/2025", art := "5", sub := "n2", ctx := "anexo" }, { act := "DL 41/2025", art := "5", sub := "n5", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/a", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/b", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/c", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "11", sub := "n1", ctx := "anexo" }, { act := "DL 41/2025", art := "11", sub := "n3", ctx := "anexo" }, { act := "DL 41/2025", art := "11", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "2", sub := "f", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/e", ctx := "anexo" }, { act := "DL 41/2025", art := "5", sub := "n2", ctx := "anexo" }, { act := "DL 41/2025", art := "5", sub := "n5", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/a", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/b", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/c", ctx := "anexo" }, { act := "DL 41/2025", art := "4", sub := "n1/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "9", sub := "n3", ctx := "anexo" }, { act := "DL 41/2025", art := "20", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "18-A", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 41/2025", art := "1", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "20-A", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2025-03-26", refs := [] }
] }

/-- DL 42/2025: Decreto-Lei n.º 42/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26 -/
def a272266 : Act := { key := "DL 42/2025", title := "Decreto-Lei n.º 42/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 42/2025", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 42/2025", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2025-03-26", refs := [{ act := "DL 42/2025", art := "6", sub := "", ctx := "decreto" }, { act := "DL 42/2025", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2025-03-26", refs := [] }
] }

/-- DL 43/2025: Decreto-Lei n.º 43/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26 -/
def a272267 : Act := { key := "DL 43/2025", title := "Decreto-Lei n.º 43/2025 - Diário da República n.º 60/2025, Série I de 2025-03-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-26", refs := [] }
] }

/-- Lei 28/2025: Lei n.º 28/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272271 : Act := { key := "Lei 28/2025", title := "Lei n.º 28/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- Lei 29/2025: Lei n.º 29/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272272 : Act := { key := "Lei 29/2025", title := "Lei n.º 29/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- Lei 30/2025: Lei n.º 30/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272273 : Act := { key := "Lei 30/2025", title := "Lei n.º 30/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- Lei 31/2025: Lei n.º 31/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272274 : Act := { key := "Lei 31/2025", title := "Lei n.º 31/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- Lei 32/2025: Lei n.º 32/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272275 : Act := { key := "Lei 32/2025", title := "Lei n.º 32/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-27", refs := [{ act := "Lei 32/2025", art := "3", sub := "", ctx := "decreto" }, { act := "Lei 32/2025", art := "4", sub := "", ctx := "decreto" }] }
] }

/-- DL 44/2025: Decreto-Lei n.º 44/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272276 : Act := { key := "DL 44/2025", title := "Decreto-Lei n.º 44/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 37/2018", art := "72", sub := "", ctx := "" }, { act := "DL 37/2018", art := "73", sub := "", ctx := "" }, { act := "DL 37/2018", art := "74", sub := "", ctx := "" }, { act := "DL 44/2025", art := "82", sub := "n6", ctx := "decreto" }, { act := "DL 44/2025", art := "82", sub := "n7", ctx := "decreto" }, { act := "DL 44/2025", art := "82", sub := "n5", ctx := "decreto" }, { act := "DL 44/2025", art := "83", sub := "", ctx := "decreto" }, { act := "DL 44/2025", art := "83-A", sub := "", ctx := "decreto" }] }
] }

/-- DL 45/2025: Decreto-Lei n.º 45/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272277 : Act := { key := "DL 45/2025", title := "Decreto-Lei n.º 45/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 109/2017", art := "15", sub := "n1", ctx := "" }, { act := "DL 6/2020", art := "31", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 45/2025", art := "5", sub := "n1", ctx := "decreto" }, { act := "DL 45/2025", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 45/2025", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- DL 46/2025: Decreto-Lei n.º 46/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272278 : Act := { key := "DL 46/2025", title := "Decreto-Lei n.º 46/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 266-D/2012", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 46/2025", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 266-D/2012", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- DL 47/2025: Decreto-Lei n.º 47/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272279 : Act := { key := "DL 47/2025", title := "Decreto-Lei n.º 47/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- DL 48/2025: Decreto-Lei n.º 48/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272280 : Act := { key := "DL 48/2025", title := "Decreto-Lei n.º 48/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- DL 49/2025: Decreto-Lei n.º 49/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272281 : Act := { key := "DL 49/2025", title := "Decreto-Lei n.º 49/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 102/2008", art := "52", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2025-03-27", refs := [{ act := "DL 102/2008", art := "29-A", sub := "", ctx := "" }, { act := "DL 102/2008", art := "46", sub := "", ctx := "" }, { act := "DL 102/2008", art := "50", sub := "", ctx := "" }, { act := "DL 102/2008", art := "65", sub := "", ctx := "" }, { act := "DL 102/2008", art := "67", sub := "", ctx := "" }] }
] }

/-- DL 50/2025: Decreto-Lei n.º 50/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27 -/
def a272282 : Act := { key := "DL 50/2025", title := "Decreto-Lei n.º 50/2025 - Diário da República n.º 61/2025, Série I de 2025-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-27", refs := [] }
] }

/-- DL 53/2025: Decreto-Lei n.º 53/2025 - Diário da República n.º 62/2025, Série I de 2025-03-28 -/
def a272285 : Act := { key := "DL 53/2025", title := "Decreto-Lei n.º 53/2025 - Diário da República n.º 62/2025, Série I de 2025-03-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2025-03-28", refs := [{ act := "DL 53/2025", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2025-03-28", refs := [{ act := "DL 53/2025", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2025-03-28", refs := [{ act := "DL 53/2025", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2025-03-28", refs := [] }
] }

/-- DL 55/2025: Decreto-Lei n.º 55/2025 - Diário da República n.º 62/2025, Série I de 2025-03-28 -/
def a272286 : Act := { key := "DL 55/2025", title := "Decreto-Lei n.º 55/2025 - Diário da República n.º 62/2025, Série I de 2025-03-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-28", refs := [] }
] }

/-- Lei 34/2025: Lei n.º 34/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31 -/
def a272292 : Act := { key := "Lei 34/2025", title := "Lei n.º 34/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-31", refs := [] }
] }

/-- Lei 35/2025: Lei n.º 35/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31 -/
def a272293 : Act := { key := "Lei 35/2025", title := "Lei n.º 35/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-31", refs := [] }
] }

/-- Lei 36/2025: Lei n.º 36/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31 -/
def a272294 : Act := { key := "Lei 36/2025", title := "Lei n.º 36/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-03-31", refs := [] }
] }

/-- DL 57/2025: Decreto-Lei n.º 57/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31 -/
def a272301 : Act := { key := "DL 57/2025", title := "Decreto-Lei n.º 57/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-03-31", refs := [{ act := "DL 57/2025", art := "7-A", sub := "", ctx := "decreto" }, { act := "DL 57/2025", art := "7-E", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-03-31", refs := [] }
] }

/-- DL 58/2025: Decreto-Lei n.º 58/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31 -/
def a272302 : Act := { key := "DL 58/2025", title := "Decreto-Lei n.º 58/2025 - Diário da República n.º 63/2025, Série I de 2025-03-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-03-31", refs := [] }
] }

/-- Lei 40/2025: Lei n.º 40/2025 - Diário da República n.º 64/2025, Série I de 2025-04-01 -/
def a272306 : Act := { key := "Lei 40/2025", title := "Lei n.º 40/2025 - Diário da República n.º 64/2025, Série I de 2025-04-01", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-01", refs := [] }
] }

/-- DL 59/2025: Decreto-Lei n.º 59/2025 - Diário da República n.º 64/2025, Série I de 2025-04-01 -/
def a272324 : Act := { key := "DL 59/2025", title := "Decreto-Lei n.º 59/2025 - Diário da República n.º 64/2025, Série I de 2025-04-01", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-01", refs := [{ act := "DL 59/2025", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-01", refs := [{ act := "DL 59/2025", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-04-01", refs := [] }
] }

/-- DL 60/2025: Decreto-Lei n.º 60/2025 - Diário da República n.º 65/2025, Série I de 2025-04-02 -/
def a272325 : Act := { key := "DL 60/2025", title := "Decreto-Lei n.º 60/2025 - Diário da República n.º 65/2025, Série I de 2025-04-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-02", refs := [{ act := "DL 60/2025", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-02", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-04-02", refs := [{ act := "DL 19/2016", art := "19-A", sub := "", ctx := "" }, { act := "DL 60/2025", art := "4", sub := "n2", ctx := "" }, { act := "DL 60/2025", art := "5", sub := "", ctx := "" }] }
] }

/-- Lei 41/2025: Lei n.º 41/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272330 : Act := { key := "Lei 41/2025", title := "Lei n.º 41/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 42/2025: Lei n.º 42/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272331 : Act := { key := "Lei 42/2025", title := "Lei n.º 42/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 43/2025: Lei n.º 43/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272332 : Act := { key := "Lei 43/2025", title := "Lei n.º 43/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 44/2025: Lei n.º 44/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272333 : Act := { key := "Lei 44/2025", title := "Lei n.º 44/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 45/2025: Lei n.º 45/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272334 : Act := { key := "Lei 45/2025", title := "Lei n.º 45/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 46/2025: Lei n.º 46/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272335 : Act := { key := "Lei 46/2025", title := "Lei n.º 46/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 47/2025: Lei n.º 47/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272336 : Act := { key := "Lei 47/2025", title := "Lei n.º 47/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 48/2025: Lei n.º 48/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272337 : Act := { key := "Lei 48/2025", title := "Lei n.º 48/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- Lei 49/2025: Lei n.º 49/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03 -/
def a272338 : Act := { key := "Lei 49/2025", title := "Lei n.º 49/2025 - Diário da República n.º 66/2025, Série I de 2025-04-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-03", refs := [] }
] }

/-- DL 62/2025: Decreto-Lei n.º 62/2025 - Diário da República n.º 67/2025, Série I de 2025-04-04 -/
def a272350 : Act := { key := "DL 62/2025", title := "Decreto-Lei n.º 62/2025 - Diário da República n.º 67/2025, Série I de 2025-04-04", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-04", refs := [{ act := "DL 103/2012", art := "2", sub := "n3/d", ctx := "" }, { act := "DL 103/2012", art := "2", sub := "n3/l", ctx := "" }, { act := "DL 103/2012", art := "2", sub := "n3/w", ctx := "" }, { act := "DL 62/2025", art := "5", sub := "", ctx := "" }, { act := "DL 103/2012", art := "2", sub := "n4/g", ctx := "" }, { act := "DL 62/2025", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-04", refs := [] }
] }

/-- Lei 50/2025: Lei n.º 50/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07 -/
def a272358 : Act := { key := "Lei 50/2025", title := "Lei n.º 50/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-07", refs := [] }
] }

/-- Lei 51/2025: Lei n.º 51/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07 -/
def a272359 : Act := { key := "Lei 51/2025", title := "Lei n.º 51/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-07", refs := [] }
] }

/-- Lei 52/2025: Lei n.º 52/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07 -/
def a272360 : Act := { key := "Lei 52/2025", title := "Lei n.º 52/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-07", refs := [] }
] }

/-- Lei 53/2025: Lei n.º 53/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07 -/
def a272361 : Act := { key := "Lei 53/2025", title := "Lei n.º 53/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-07", refs := [] }
] }

/-- RAR 125/2025: Resolução da Assembleia da República n.º 125/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07 -/
def a272362 : Act := { key := "RAR 125/2025", title := "Resolução da Assembleia da República n.º 125/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2025-04-07", refs := [{ act := "RAR 125/2025", art := "7", sub := "n1", ctx := "anexo" }, { act := "RAR 125/2025", art := "7", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2025-04-07", refs := [] }
] }

/-- DL 63/2025: Decreto-Lei n.º 63/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07 -/
def a272363 : Act := { key := "DL 63/2025", title := "Decreto-Lei n.º 63/2025 - Diário da República n.º 68/2025, Série I de 2025-04-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-07", refs := [{ act := "Lei 35/2014", art := "4", sub := "", ctx := "" }, { act := "Lei 12-A/2008", art := "109", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-07", refs := [{ act := "DL 43-B/2024", art := "10", sub := "", ctx := "" }, { act := "Lei 25/2017", art := "8", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-07", refs := [{ act := "DL 63/2025", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-04-07", refs := [{ act := "Lei 12-A/2008", art := "88", sub := "", ctx := "" }, { act := "Lei 12-A/2008", art := "115", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2025-04-07", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2025-04-07", refs := [] }
] }

/-- RAR 126/2025: Resolução da Assembleia da República n.º 126/2025 - Diário da República n.º 69/2025, Série I de 2025-04-08 -/
def a272369 : Act := { key := "RAR 126/2025", title := "Resolução da Assembleia da República n.º 126/2025 - Diário da República n.º 69/2025, Série I de 2025-04-08", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2025-04-08", refs := [{ act := "DL 4/2015", art := "69", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2025-04-08", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2025-04-08", refs := [] }
] }

/-- Lei 53-A/2025: Lei n.º 53-A/2025 - Diário da República n.º 70/2025, Suplemento, Série I de 2025-04-09 -/
def a272380 : Act := { key := "Lei 53-A/2025", title := "Lei n.º 53-A/2025 - Diário da República n.º 70/2025, Suplemento, Série I de 2025-04-09", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-09", refs := [] }
] }

/-- Lei 54/2025: Lei n.º 54/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10 -/
def a272381 : Act := { key := "Lei 54/2025", title := "Lei n.º 54/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-10", refs := [] }
] }

/-- DL 64/2025: Decreto-Lei n.º 64/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10 -/
def a272383 : Act := { key := "DL 64/2025", title := "Decreto-Lei n.º 64/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-10", refs := [] }
] }

/-- DL 65/2025: Decreto-Lei n.º 65/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10 -/
def a272384 : Act := { key := "DL 65/2025", title := "Decreto-Lei n.º 65/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-10", refs := [] }
] }

/-- DL 66/2025: Decreto-Lei n.º 66/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10 -/
def a272385 : Act := { key := "DL 66/2025", title := "Decreto-Lei n.º 66/2025 - Diário da República n.º 71/2025, Série I de 2025-04-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-10", refs := [] }
] }

/-- DL 67/2025: Decreto-Lei n.º 67/2025 - Diário da República n.º 72/2025, Série I de 2025-04-11 -/
def a272390 : Act := { key := "DL 67/2025", title := "Decreto-Lei n.º 67/2025 - Diário da República n.º 72/2025, Série I de 2025-04-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-11", refs := [{ act := "DL 43-B/2024", art := "2", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-11", refs := [{ act := "Lei 35/2014", art := "154", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2025-04-11", refs := [{ act := "DL 67/2025", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2025-04-11", refs := [{ act := "DL 67/2025", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2025-04-11", refs := [{ act := "DL 43-B/2024", art := "5", sub := "n1/a", ctx := "" }, { act := "DL 43-B/2024", art := "5", sub := "n1/c", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2025-04-11", refs := [{ act := "DL 67/2025", art := "18", sub := "", ctx := "decreto" }, { act := "DL 67/2025", art := "22", sub := "", ctx := "decreto" }, { act := "DL 67/2025", art := "25", sub := "", ctx := "decreto" }, { act := "Lei 35/2014", art := "4", sub := "", ctx := "" }, { act := "Lei 12-A/2008", art := "109", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2025-04-11", refs := [{ act := "DL 43-B/2024", art := "10", sub := "", ctx := "" }, { act := "Lei 25/2017", art := "8", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2025-04-11", refs := [{ act := "DL 67/2025", art := "3", sub := "", ctx := "" }, { act := "DL 67/2025", art := "17", sub := "", ctx := "" }, { act := "DL 67/2025", art := "26", sub := "", ctx := "" }] }
] }

/-- DL 68/2025: Decreto-Lei n.º 68/2025 - Diário da República n.º 72/2025, Série I de 2025-04-11 -/
def a272391 : Act := { key := "DL 68/2025", title := "Decreto-Lei n.º 68/2025 - Diário da República n.º 72/2025, Série I de 2025-04-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-11", refs := [] }
] }

/-- DRR 12/2025/A: Decreto Regulamentar Regional n.º 12/2025/A - Diário da República n.º 73/2025, Série I de 2025-04-14 -/
def a272406 : Act := { key := "DRR 12/2025/A", title := "Decreto Regulamentar Regional n.º 12/2025/A - Diário da República n.º 73/2025, Série I de 2025-04-14", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "2", sub := "n1/d", ctx := "" }, { act := "DLR 20/2023/A", art := "2", sub := "n1/c", ctx := "" }, { act := "DLR 20/2023/A", art := "2", sub := "n1/b", ctx := "" }, { act := "DLR 20/2023/A", art := "2", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "2", sub := "n1/d", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DL 20-A/2023", art := "4", sub := "d", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "7", sub := "n1", ctx := "" }, { act := "DLR 20/2023/A", art := "7", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "15", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "11", sub := "", ctx := "" }, { act := "DL 20-A/2023", art := "12", sub := "", ctx := "" }, { act := "DLR 20/2023/A", art := "3", sub := "q", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DL 20-A/2023", art := "28", sub := "n2/a", ctx := "" }, { act := "DL 20-A/2023", art := "28", sub := "n2/b", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "15", sub := "", ctx := "anexo" }] },
    { ctx := "anexo4", label := "1", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "2", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo4", label := "2", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "3", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DL 20-A/2023", art := "4", sub := "d", ctx := "" }] },
    { ctx := "anexo4", label := "4", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "5", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "anexo4", label := "6", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "7", sub := "n1", ctx := "" }, { act := "DLR 20/2023/A", art := "7", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo4", label := "7", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "8", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo4", label := "9", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "5", sub := "b", ctx := "anexo4" }] },
    { ctx := "anexo4", label := "10", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "11", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "12", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "15", sub := "n1", ctx := "" }] },
    { ctx := "anexo4", label := "13", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "14", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "15", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "11", sub := "", ctx := "" }, { act := "DL 20-A/2023", art := "12", sub := "", ctx := "" }, { act := "DLR 20/2023/A", art := "3", sub := "q", ctx := "" }] },
    { ctx := "anexo4", label := "16", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DL 20-A/2023", art := "28", sub := "n2/a", ctx := "" }, { act := "DL 20-A/2023", art := "28", sub := "n2/b", ctx := "" }] },
    { ctx := "anexo4", label := "17", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo4", label := "18", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "15", sub := "", ctx := "anexo4" }] },
    { ctx := "anexo7", label := "1", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "2", sub := "n1/b", ctx := "" }] },
    { ctx := "anexo7", label := "2", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "3", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DL 20-A/2023", art := "4", sub := "d", ctx := "" }, { act := "DL 20-A/2023", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo7", label := "4", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "5", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "6", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "5", sub := "n1", ctx := "" }, { act := "DLR 20/2023/A", art := "5", sub := "n1/m", ctx := "" }] },
    { ctx := "anexo7", label := "7", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "7", sub := "n1", ctx := "" }, { act := "DLR 20/2023/A", art := "7", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo7", label := "8", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "4", sub := "a", ctx := "anexo7" }, { act := "DRR 12/2025/A", art := "2", sub := "n1/b", ctx := "anexo7" }, { act := "DRR 12/2025/A", art := "4", sub := "b", ctx := "anexo7" }] },
    { ctx := "anexo7", label := "9", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo7", label := "10", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "11", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "12", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "13", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "15", sub := "n1", ctx := "" }] },
    { ctx := "anexo7", label := "14", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "15", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo7", label := "16", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "11", sub := "", ctx := "" }, { act := "DL 20-A/2023", art := "12", sub := "", ctx := "" }, { act := "DLR 20/2023/A", art := "3", sub := "q", ctx := "" }] },
    { ctx := "anexo7", label := "17", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "14", sub := "n1", ctx := "" }, { act := "DL 20-A/2023", art := "28", sub := "n2/b", ctx := "" }] },
    { ctx := "anexo7", label := "18", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "16", sub := "", ctx := "anexo7" }] },
    { ctx := "anexo10", label := "1", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "2", sub := "n1/a", ctx := "" }] },
    { ctx := "anexo10", label := "2", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "16", sub := "n3", ctx := "" }] },
    { ctx := "anexo10", label := "3", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DL 20-A/2023", art := "4", sub := "d", ctx := "" }] },
    { ctx := "anexo10", label := "4", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo10", label := "5", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo10", label := "6", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "5", sub := "n1", ctx := "" }, { act := "DLR 20/2023/A", art := "5", sub := "n1/m", ctx := "" }] },
    { ctx := "anexo10", label := "7", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "7", sub := "n1", ctx := "" }, { act := "DLR 20/2023/A", art := "7", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo10", label := "8", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "4", sub := "a", ctx := "anexo10" }, { act := "DRR 12/2025/A", art := "4", sub := "b", ctx := "anexo10" }, { act := "DRR 12/2025/A", art := "4", sub := "c", ctx := "anexo10" }] },
    { ctx := "anexo10", label := "9", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo10", label := "10", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo10", label := "11", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo10", label := "12", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo10", label := "13", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "15", sub := "n1", ctx := "" }] },
    { ctx := "anexo10", label := "14", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo10", label := "15", status := .inForce, vigor := "2025-04-14", refs := [] },
    { ctx := "anexo10", label := "16", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "11", sub := "", ctx := "" }, { act := "DL 20-A/2023", art := "12", sub := "", ctx := "" }, { act := "DLR 20/2023/A", art := "3", sub := "q", ctx := "" }] },
    { ctx := "anexo10", label := "17", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DLR 20/2023/A", art := "14", sub := "n1", ctx := "" }, { act := "DL 20-A/2023", art := "28", sub := "n2/b", ctx := "" }] },
    { ctx := "anexo10", label := "18", status := .inForce, vigor := "2025-04-14", refs := [{ act := "DRR 12/2025/A", art := "16", sub := "", ctx := "anexo10" }] }
] }

/-- DL 69/2025: Decreto-Lei n.º 69/2025 - Diário da República n.º 79/2025, Série I de 2025-04-23 -/
def a272446 : Act := { key := "DL 69/2025", title := "Decreto-Lei n.º 69/2025 - Diário da República n.º 79/2025, Série I de 2025-04-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-23", refs := [] }
] }

/-- DRR 13/2025/A: Decreto Regulamentar Regional n.º 13/2025/A - Diário da República n.º 79/2025, Série I de 2025-04-23 -/
def a272451 : Act := { key := "DRR 13/2025/A", title := "Decreto Regulamentar Regional n.º 13/2025/A - Diário da República n.º 79/2025, Série I de 2025-04-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-23", refs := [{ act := "DL 18/2008", art := "258", sub := "", ctx := "" }, { act := "DL 18/2008", art := "259", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-23", refs := [{ act := "DRR 13/2025/A", art := "4", sub := "", ctx := "decreto" }, { act := "DRR 13/2025/A", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-23", refs := [{ act := "DRR 13/2025/A", art := "3", sub := "n1/a", ctx := "decreto" }, { act := "DRR 13/2025/A", art := "3", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2025-04-23", refs := [] }
] }

/-- Decreto 6-A/2025: Decreto n.º 6-A/2025 - Diário da República n.º 79/2025, Suplemento, Série I de 2025-04-23 -/
def a272452 : Act := { key := "Decreto 6-A/2025", title := "Decreto n.º 6-A/2025 - Diário da República n.º 79/2025, Suplemento, Série I de 2025-04-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-23", refs := [] }
] }

/-- Lei 55/2025: Lei n.º 55/2025 - Diário da República n.º 81/2025, Série I de 2025-04-28 -/
def a272454 : Act := { key := "Lei 55/2025", title := "Lei n.º 55/2025 - Diário da República n.º 81/2025, Série I de 2025-04-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-28", refs := [{ act := "DL 124/1999", art := "7", sub := "", ctx := "" }, { act := "DL 124/1999", art := "8", sub := "", ctx := "" }, { act := "DL 124/1999", art := "39", sub := "", ctx := "" }, { act := "DL 124/1999", art := "40", sub := "", ctx := "" }, { act := "DL 124/1999", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "4", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "4", sub := "n1", ctx := "anexo" }, { act := "Lei 55/2025", art := "5", sub := "", ctx := "anexo" }, { act := "Lei 55/2025", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2025-04-28", refs := [{ act := "DL 74/2006", art := "57", sub := "n1/d", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "2", sub := "n1", ctx := "anexo" }, { act := "Lei 55/2025", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "12", sub := "n5/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 62/2007", art := "50", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "2", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "21", sub := "n2", ctx := "anexo" }, { act := "Lei 55/2025", art := "21", sub := "n3", ctx := "anexo" }, { act := "DL 4/2015", art := "69", sub := "", ctx := "" }, { act := "DL 4/2015", art := "76", sub := "", ctx := "" }, { act := "Lei 66-B/2007", art := "3", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 66-B/2007", art := "53", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "3", sub := "", ctx := "anexo" }, { act := "Lei 55/2025", art := "8", sub := "n1", ctx := "anexo" }, { act := "Lei 55/2025", art := "8", sub := "n3", ctx := "anexo" }, { act := "Lei 55/2025", art := "8", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "2", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "2", sub := "n1/b", ctx := "anexo" }, { act := "Lei 55/2025", art := "2", sub := "n1/c", ctx := "anexo" }] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2025-04-28", refs := [{ act := "DL 124/1999", art := "4", sub := "", ctx := "" }, { act := "DL 124/1999", art := "7", sub := "", ctx := "" }, { act := "DL 124/1999", art := "8", sub := "n3", ctx := "" }, { act := "DL 124/1999", art := "8", sub := "n4", ctx := "" }, { act := "DL 124/1999", art := "8", sub := "n5", ctx := "" }] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2025-04-28", refs := [{ act := "DL 124/1999", art := "9", sub := "", ctx := "" }, { act := "DL 124/1999", art := "14", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2025-04-28", refs := [{ act := "DL 124/1999", art := "19", sub := "", ctx := "" }, { act := "DL 124/1999", art := "21", sub := "", ctx := "" }, { act := "DL 124/1999", art := "22", sub := "", ctx := "" }, { act := "DL 124/1999", art := "40", sub := "", ctx := "" }, { act := "DL 124/1999", art := "41", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "3", sub := "n1", ctx := "anexo2" }, { act := "DL 124/1999", art := "8", sub := "n1", ctx := "" }, { act := "DL 124/1999", art := "8", sub := "n3", ctx := "" }, { act := "DL 124/1999", art := "8", sub := "n4", ctx := "" }] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "3", sub := "n1", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2025-04-28", refs := [{ act := "Lei 55/2025", art := "1", sub := "n1", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo3", label := "1", status := .inForce, vigor := "2025-04-28", refs := [] },
    { ctx := "anexo3", label := "2", status := .inForce, vigor := "2025-04-28", refs := [] }
] }

/-- DL 70/2025: Decreto-Lei n.º 70/2025 - Diário da República n.º 82/2025, Série I de 2025-04-29 -/
def a272457 : Act := { key := "DL 70/2025", title := "Decreto-Lei n.º 70/2025 - Diário da República n.º 82/2025, Série I de 2025-04-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 109-E/2021", art := "9-B", sub := "", ctx := "" }, { act := "DL 109-E/2021", art := "13-B", sub := "", ctx := "" }, { act := "DL 109-E/2021", art := "13-F", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "4", sub := "n1/e", ctx := "decreto" }] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "2", sub := "n3/g", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "9-A", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "9-B", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "9-C", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "9-D", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 166/1998", art := "4", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "13-A", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "13-B", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "13-C", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "13-D", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "2", sub := "n3/i", ctx := "anexo" }] },
    { ctx := "anexo", label := "13-E", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "13-F", status := .inForce, vigor := "2025-04-29", refs := [{ act := "Lei 2/2004", art := "13", sub := "", ctx := "" }, { act := "Lei 2/2004", art := "15", sub := "", ctx := "" }, { act := "Lei 2/2004", art := "16", sub := "", ctx := "" }, { act := "Lei 2/2004", art := "17", sub := "", ctx := "" }, { act := "Lei 2/2004", art := "25", sub := "", ctx := "" }, { act := "Lei 2/2004", art := "26", sub := "", ctx := "" }, { act := "Lei 2/2004", art := "28", sub := "", ctx := "" }, { act := "Lei 2/2004", art := "31", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "13-G", status := .inForce, vigor := "2025-04-29", refs := [{ act := "Lei 35/2014", art := "164", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "26-A", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2025-04-29", refs := [{ act := "Lei 37/2014", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "15", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 70/2025", art := "15", sub := "", ctx := "anexo2" }, { act := "DL 70/2025", art := "17", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 70/2025", art := "7", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "15", sub := "", ctx := "anexo2" }, { act := "DL 4/2015", art := "69", sub := "", ctx := "" }, { act := "DL 4/2015", art := "73", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "15", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "6", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "13", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "6", sub := "n1", ctx := "anexo2" }, { act := "DL 70/2025", art := "6", sub := "n2", ctx := "anexo2" }, { act := "DL 70/2025", art := "7", sub := "n1", ctx := "anexo2" }, { act := "DL 70/2025", art := "15", sub := "n1", ctx := "anexo2" }, { act := "DL 70/2025", art := "6", sub := "n4", ctx := "anexo2" }, { act := "DL 70/2025", art := "6", sub := "n5", ctx := "anexo2" }, { act := "DL 70/2025", art := "6", sub := "n6", ctx := "anexo2" }, { act := "DL 70/2025", art := "6", sub := "n7", ctx := "anexo2" }, { act := "DL 70/2025", art := "6", sub := "n8", ctx := "anexo2" }, { act := "DL 70/2025", art := "7", sub := "n3", ctx := "anexo2" }, { act := "DL 70/2025", art := "7", sub := "n4", ctx := "anexo2" }, { act := "DL 70/2025", art := "7", sub := "n5", ctx := "anexo2" }, { act := "DL 70/2025", art := "7", sub := "n6", ctx := "anexo2" }, { act := "DL 70/2025", art := "7", sub := "n7", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "20", sub := "n1", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2025-04-29", refs := [] },
    { ctx := "anexo2", label := "34", status := .inForce, vigor := "2025-04-29", refs := [{ act := "DL 70/2025", art := "4", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "35", status := .inForce, vigor := "2025-04-29", refs := [] }
] }

/-- DL 71/2025: Decreto-Lei n.º 71/2025 - Diário da República n.º 86/2025, Série I de 2025-05-06 -/
def a272472 : Act := { key := "DL 71/2025", title := "Decreto-Lei n.º 71/2025 - Diário da República n.º 86/2025, Série I de 2025-05-06", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-05-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2025-05-06", refs := [] }
] }

end PtLaw.Acts