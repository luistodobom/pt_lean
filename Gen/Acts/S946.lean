import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DLR 28/2021/M: Decreto Legislativo Regional n.º 28/2021/M - Diário da República n.º 243/2021, Série I de 2021-12-17 -/
def a267672 : Act := { key := "DLR 28/2021/M", title := "Decreto Legislativo Regional n.º 28/2021/M - Diário da República n.º 243/2021, Série I de 2021-12-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "8", sub := "", ctx := "" }, { act := "DLR 28/2021/M", art := "9", sub := "", ctx := "" }, { act := "DLR 28/2021/M", art := "5", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "6", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "16", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "14", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "8", sub := "n1", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "8", sub := "n2", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "8", sub := "n2/a", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "8", sub := "n2/b", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "8", sub := "n2/c", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "9", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "14", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "13", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "18", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "8", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "9", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "18", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "16", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "13", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "16", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "22", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "10", sub := "n2", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "17", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "17", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "14", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "15", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "7", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "10", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "13", sub := "n3", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "13", sub := "n4", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "17", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "19", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "18", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "12", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DLR 28/2021/M", art := "17", sub := "", ctx := "decreto" }, { act := "DLR 28/2021/M", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-12-17", refs := [] }
] }

/-- DRR 14/2021/M: Decreto Regulamentar Regional n.º 14/2021/M - Diário da República n.º 243/2021, Série I de 2021-12-17 -/
def a267674 : Act := { key := "DRR 14/2021/M", title := "Decreto Regulamentar Regional n.º 14/2021/M - Diário da República n.º 243/2021, Série I de 2021-12-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DL 18/2008", art := "55", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-17", refs := [{ act := "DRR 14/2021/M", art := "6", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-17", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-17", refs := [] }
] }

/-- Portaria 309-A/2021: Portaria n.º 309-A/2021 - Diário da República n.º 243/2021, 1º Suplemento, Série I de 2021-12-17 -/
def a267675 : Act := { key := "Portaria 309-A/2021", title := "Portaria n.º 309-A/2021 - Diário da República n.º 243/2021, 1º Suplemento, Série I de 2021-12-17", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-12-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-12-17", refs := [] }
] }

/-- Lei 93/2021: Lei n.º 93/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20 -/
def a267676 : Act := { key := "Lei 93/2021", title := "Lei n.º 93/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 5/2002", art := "1", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "7", sub := "n2/a", ctx := "decreto" }, { act := "Lei 93/2021", art := "7", sub := "n2/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "11", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "15", sub := "", ctx := "decreto" }, { act := "DL 78/1987", art := "242", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "7", sub := "n2", ctx := "decreto" }, { act := "Lei 93/2021", art := "12", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "3", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "6", sub := "n4/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "7", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "21", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "5", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "6", sub := "n4", ctx := "decreto" }, { act := "Lei 93/2021", art := "18", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "8", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "9", sub := "n2", ctx := "decreto" }, { act := "Lei 93/2021", art := "9", sub := "n3", ctx := "decreto" }, { act := "Lei 93/2021", art := "9", sub := "n1", ctx := "decreto" }, { act := "Lei 93/2021", art := "9", sub := "n4", ctx := "decreto" }, { act := "Lei 93/2021", art := "10", sub := "n1", ctx := "decreto" }, { act := "Lei 93/2021", art := "10", sub := "n2", ctx := "decreto" }, { act := "Lei 93/2021", art := "11", sub := "n1", ctx := "decreto" }, { act := "Lei 93/2021", art := "11", sub := "n4", ctx := "decreto" }, { act := "Lei 93/2021", art := "13", sub := "n1", ctx := "decreto" }, { act := "Lei 93/2021", art := "13", sub := "n2", ctx := "decreto" }, { act := "Lei 93/2021", art := "13", sub := "n3", ctx := "decreto" }, { act := "Lei 93/2021", art := "13", sub := "n4", ctx := "decreto" }, { act := "Lei 93/2021", art := "14", sub := "n1", ctx := "decreto" }, { act := "Lei 93/2021", art := "14", sub := "n2", ctx := "decreto" }, { act := "Lei 93/2021", art := "16", sub := "a", ctx := "decreto" }, { act := "Lei 93/2021", art := "16", sub := "h", ctx := "decreto" }, { act := "Lei 93/2021", art := "20", sub := "n1", ctx := "decreto" }, { act := "Lei 93/2021", art := "20", sub := "n3", ctx := "decreto" }, { act := "Lei 93/2021", art := "20", sub := "n5", ctx := "decreto" }, { act := "Lei 93/2021", art := "20", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Lei 93/2021", art := "27", sub := "", ctx := "decreto" }, { act := "Lei 93/2021", art := "3", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2021-12-20", refs := [] }
] }

/-- Decreto 26/2021: Decreto n.º 26/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20 -/
def a267682 : Act := { key := "Decreto 26/2021", title := "Decreto n.º 26/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-20", refs := [] }
] }

/-- Decreto 27/2021: Decreto n.º 27/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20 -/
def a267683 : Act := { key := "Decreto 27/2021", title := "Decreto n.º 27/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Decreto 27/2021", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Decreto 27/2021", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Decreto 27/2021", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-20", refs := [] }
] }

/-- Portaria 310/2021: Portaria n.º 310/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20 -/
def a267686 : Act := { key := "Portaria 310/2021", title := "Portaria n.º 310/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DL 287/2003", art := "39", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DL 287/2003", art := "13", sub := "", ctx := "" }, { act := "DL 287/2003", art := "37", sub := "", ctx := "" }] }
] }

/-- Portaria 311/2021: Portaria n.º 311/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20 -/
def a267687 : Act := { key := "Portaria 311/2021", title := "Portaria n.º 311/2021 - Diário da República n.º 244/2021, Série I de 2021-12-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Portaria 174/2014", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "2021-12-20", refs := [{ act := "Portaria 311/2021", art := "14", sub := "", ctx := "" }, { act := "Portaria 311/2021", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "2021-12-20", refs := [] }
] }

/-- DRR 15/2021/M: Decreto Regulamentar Regional n.º 15/2021/M - Diário da República n.º 244/2021, Série I de 2021-12-20 -/
def a267688 : Act := { key := "DRR 15/2021/M", title := "Decreto Regulamentar Regional n.º 15/2021/M - Diário da República n.º 244/2021, Série I de 2021-12-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "1", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DRR 9/2021/M", art := "1", sub := "b", ctx := "" }] },
    { ctx := "anexo3", label := "2", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "3", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "5", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "6", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "7", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "8", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "9", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "10", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DL 11/2012", art := "3", sub := "n1", ctx := "" }] },
    { ctx := "anexo3", label := "11", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "12", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "13", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "14", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "15", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "16", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "17", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "18", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "19", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "19-A", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "20", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "21", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "22", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DLR 11/2018/M", art := "6", sub := "", ctx := "" }, { act := "DLR 11/2018/M", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "23", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "24", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "25", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "26", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "27", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "28", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DRR 15/2021/M", art := "24", sub := "", ctx := "anexo3" }, { act := "DRR 15/2021/M", art := "26", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "29", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo3", label := "30", status := .inForce, vigor := "2021-12-20", refs := [] }
] }

/-- DRR 16/2021/M: Decreto Regulamentar Regional n.º 16/2021/M - Diário da República n.º 244/2021, Série I de 2021-12-20 -/
def a267689 : Act := { key := "DRR 16/2021/M", title := "Decreto Regulamentar Regional n.º 16/2021/M - Diário da República n.º 244/2021, Série I de 2021-12-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DLR 17/2007/M", art := "8", sub := "", ctx := "" }, { act := "DLR 17/2007/M", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DL 11/2012", art := "13", sub := "n10", ctx := "" }, { act := "DL 11/2012", art := "13", sub := "n11", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DRR 4/2021/M", art := "16", sub := "n3", ctx := "" }, { act := "DLR 17/2007/M", art := "21", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DLR 18/2020/M", art := "71", sub := "n2", ctx := "" }, { act := "DLR 18/2020/M", art := "71", sub := "n3", ctx := "" }, { act := "DLR 18/2020/M", art := "71", sub := "n7", ctx := "" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DRR 16/2021/M", art := "1", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-12-20", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-12-20", refs := [{ act := "DRR 16/2021/M", art := "21", sub := "n2", ctx := "anexo" }] }
] }

/-- Lei 94/2021: Lei n.º 94/2021 - Diário da República n.º 245/2021, Série I de 2021-12-21 -/
def a267690 : Act := { key := "Lei 94/2021", title := "Lei n.º 94/2021 - Diário da República n.º 245/2021, Série I de 2021-12-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "3-A", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-21", refs := [{ act := "DL 48/1995", art := "24", sub := "", ctx := "" }, { act := "DL 48/1995", art := "25", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 94/2021", art := "2", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "6-A", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 94/2021", art := "16", sub := "n2", ctx := "anexo" }, { act := "Lei 94/2021", art := "18", sub := "n1", ctx := "anexo" }, { act := "Lei 94/2021", art := "18", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 94/2021", art := "17", sub := "n1", ctx := "anexo" }, { act := "Lei 94/2021", art := "17", sub := "n2", ctx := "anexo" }, { act := "Lei 94/2021", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18-A", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 94/2021", art := "16", sub := "", ctx := "anexo" }, { act := "Lei 94/2021", art := "18", sub := "", ctx := "anexo" }, { act := "DL 48/1995", art := "202", sub := "a", ctx := "" }, { act := "DL 48/1995", art := "202", sub := "b", ctx := "" }, { act := "DL 48/1995", art := "11", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "19-A", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 94/2021", art := "17", sub := "n1", ctx := "anexo" }, { act := "Lei 94/2021", art := "16", sub := "n1", ctx := "anexo" }, { act := "Lei 94/2021", art := "17", sub := "n2", ctx := "anexo" }, { act := "Lei 94/2021", art := "18", sub := "n1", ctx := "anexo" }, { act := "Lei 94/2021", art := "18", sub := "n3", ctx := "anexo" }, { act := "Lei 94/2021", art := "16", sub := "n2", ctx := "anexo" }, { act := "Lei 94/2021", art := "18", sub := "n2", ctx := "anexo" }, { act := "Lei 94/2021", art := "16", sub := "", ctx := "anexo" }, { act := "Lei 94/2021", art := "18", sub := "", ctx := "anexo" }, { act := "Lei 94/2021", art := "19", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "27-A", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 27/1996", art := "13", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 94/2021", art := "27-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2021-12-21", refs := [{ act := "DL 48/1995", art := "408", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2021-12-21", refs := [{ act := "Lei 94/2021", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2021-12-21", refs := [] }
] }

/-- Decreto 28/2021: Decreto n.º 28/2021 - Diário da República n.º 245/2021, Série I de 2021-12-21 -/
def a267701 : Act := { key := "Decreto 28/2021", title := "Decreto n.º 28/2021 - Diário da República n.º 245/2021, Série I de 2021-12-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-21", refs := [] }
] }

/-- Portaria 312/2021: Portaria n.º 312/2021 - Diário da República n.º 245/2021, Série I de 2021-12-21 -/
def a267702 : Act := { key := "Portaria 312/2021", title := "Portaria n.º 312/2021 - Diário da República n.º 245/2021, Série I de 2021-12-21", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-12-21", refs := [] }
] }

/-- DRR 16-A/2021/M: Decreto Regulamentar Regional n.º 16-A/2021/M - Diário da República n.º 245/2021, 1º Suplemento, Série I de 2021-12-21 -/
def a267705 : Act := { key := "DRR 16-A/2021/M", title := "Decreto Regulamentar Regional n.º 16-A/2021/M - Diário da República n.º 245/2021, 1º Suplemento, Série I de 2021-12-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-21", refs := [{ act := "DRR 16-A/2021/M", art := "2", sub := "", ctx := "" }, { act := "DL 28-B/2020", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-21", refs := [] }
] }

/-- Portaria 312-A/2021: Portaria n.º 312-A/2021 - Diário da República n.º 245/2021, 2º Suplemento, Série I de 2021-12-21 -/
def a267706 : Act := { key := "Portaria 312-A/2021", title := "Portaria n.º 312-A/2021 - Diário da República n.º 245/2021, 2º Suplemento, Série I de 2021-12-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-21", refs := [] }
] }

/-- Decreto 29/2021: Decreto n.º 29/2021 - Diário da República n.º 246/2021, Série I de 2021-12-22 -/
def a267714 : Act := { key := "Decreto 29/2021", title := "Decreto n.º 29/2021 - Diário da República n.º 246/2021, Série I de 2021-12-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-22", refs := [{ act := "Decreto 29/2021", art := "15", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-22", refs := [] }
] }

/-- Portaria 313/2021: Portaria n.º 313/2021 - Diário da República n.º 246/2021, Série I de 2021-12-22 -/
def a267715 : Act := { key := "Portaria 313/2021", title := "Portaria n.º 313/2021 - Diário da República n.º 246/2021, Série I de 2021-12-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-22", refs := [{ act := "Lei 50/2012", art := "10", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-22", refs := [{ act := "Lei 29/1987", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-22", refs := [] }
] }

/-- DL 119-A/2021: Decreto-Lei n.º 119-A/2021 - Diário da República n.º 246/2021, 1º Suplemento, Série I de 2021-12-22 -/
def a267716 : Act := { key := "DL 119-A/2021", title := "Decreto-Lei n.º 119-A/2021 - Diário da República n.º 246/2021, 1º Suplemento, Série I de 2021-12-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-22", refs := [{ act := "Lei 13/2020", art := "2", sub := "", ctx := "" }, { act := "DL 102-D/2020", art := "11", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-22", refs := [{ act := "DL 16/2020", art := "2", sub := "", ctx := "" }, { act := "DL 16/2020", art := "4", sub := "", ctx := "" }, { act := "DL 16/2020", art := "8", sub := "", ctx := "" }, { act := "DL 16/2020", art := "11", sub := "", ctx := "" }, { act := "DL 16/2020", art := "13", sub := "", ctx := "" }, { act := "DL 16/2020", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-22", refs := [{ act := "Lei 13/2020", art := "2", sub := "", ctx := "" }, { act := "Lei 13/2020", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-22", refs := [{ act := "DL 102-D/2020", art := "11", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-22", refs := [{ act := "DL 108/2017", art := "18", sub := "n3", ctx := "" }, { act := "DL 109/2017", art := "23", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-22", refs := [{ act := "DL 119-A/2021", art := "13", sub := "", ctx := "decreto" }, { act := "DL 119-A/2021", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-22", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-22", refs := [{ act := "DL 119-A/2021", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-22", refs := [{ act := "DL 10-A/2020", art := "16", sub := "", ctx := "" }, { act := "DL 10-A/2020", art := "18-B", sub := "", ctx := "" }, { act := "DL 10-A/2020", art := "35-X", sub := "", ctx := "" }, { act := "DL 119-A/2021", art := "13", sub := "", ctx := "decreto" }, { act := "DL 119-A/2021", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-22", refs := [] }
] }

/-- Portaria 315/2021: Portaria n.º 315/2021 - Diário da República n.º 247/2021, Série I de 2021-12-23 -/
def a267731 : Act := { key := "Portaria 315/2021", title := "Portaria n.º 315/2021 - Diário da República n.º 247/2021, Série I de 2021-12-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-23", refs := [] }
] }

/-- Portaria 316/2021: Portaria n.º 316/2021 - Diário da República n.º 247/2021, Série I de 2021-12-23 -/
def a267732 : Act := { key := "Portaria 316/2021", title := "Portaria n.º 316/2021 - Diário da República n.º 247/2021, Série I de 2021-12-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DL 119/2012", art := "9", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-23", refs := [] }
] }

/-- Portaria 317/2021: Portaria n.º 317/2021 - Diário da República n.º 247/2021, Série I de 2021-12-23 -/
def a267733 : Act := { key := "Portaria 317/2021", title := "Portaria n.º 317/2021 - Diário da República n.º 247/2021, Série I de 2021-12-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-23", refs := [] }
] }

/-- DLR 38/2021/A: Decreto Legislativo Regional n.º 38/2021/A - Diário da República n.º 247/2021, Série I de 2021-12-23 -/
def a267734 : Act := { key := "DLR 38/2021/A", title := "Decreto Legislativo Regional n.º 38/2021/A - Diário da República n.º 247/2021, Série I de 2021-12-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 38/2021/A", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 23/1987/A", art := "8", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Lei 8/2012", art := "6", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 27/2015/A", art := "43", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 2/1999/A", art := "6", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 2/1999/A", art := "9", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 15-A/2021/A", art := "54", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 8/2002/A", art := "11", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DLR 25/2008/A", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "2021-12-23", refs := [] }
] }

/-- DL 119-B/2021: Decreto-Lei n.º 119-B/2021 - Diário da República n.º 247/2021, 1º Suplemento, Série I de 2021-12-23 -/
def a267735 : Act := { key := "DL 119-B/2021", title := "Decreto-Lei n.º 119-B/2021 - Diário da República n.º 247/2021, 1º Suplemento, Série I de 2021-12-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DL 67/2003", art := "5-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-23", refs := [] }
] }

/-- Portaria 317-A/2021: Portaria n.º 317-A/2021 - Diário da República n.º 247/2021, 2º Suplemento, Série I de 2021-12-23 -/
def a267737 : Act := { key := "Portaria 317-A/2021", title := "Portaria n.º 317-A/2021 - Diário da República n.º 247/2021, 2º Suplemento, Série I de 2021-12-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DL 71/2007", art := "30", sub := "n1/b", ctx := "" }, { act := "DL 71/2007", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DL 133/2013", art := "25", sub := "n4", ctx := "" }, { act := "DL 71/2007", art := "18", sub := "n1", ctx := "" }, { act := "DL 133/2013", art := "24", sub := "", ctx := "" }, { act := "DL 133/2013", art := "39", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DR 1/2014", art := "4", sub := "n1/f", ctx := "" }, { act := "DL 71/2007", art := "6", sub := "", ctx := "" }, { act := "DL 71/2007", art := "30", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DL 133/2013", art := "39", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-A/2021", art := "5", sub := "n5", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "5", sub := "n6", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "5", sub := "n7", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "6", sub := "n1/c", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "6", sub := "n1/d", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "6", sub := "n1/e", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "6", sub := "n2/c", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "6", sub := "n2/d", ctx := "decreto" }, { act := "Portaria 317-A/2021", art := "6", sub := "n2/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-A/2021", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-23", refs := [] }
] }

/-- Portaria 317-B/2021: Portaria n.º 317-B/2021 - Diário da República n.º 247/2021, 2º Suplemento, Série I de 2021-12-23 -/
def a267738 : Act := { key := "Portaria 317-B/2021", title := "Portaria n.º 317-B/2021 - Diário da República n.º 247/2021, 2º Suplemento, Série I de 2021-12-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DL 159/2014", art := "3", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "7", sub := "", ctx := "" }, { act := "Portaria 317-B/2021", art := "11", sub := "", ctx := "" }, { act := "Portaria 317-B/2021", art := "13-B", sub := "", ctx := "" }, { act := "Portaria 317-B/2021", art := "13-F", sub := "", ctx := "" }, { act := "DL 137/2014", art := "36", sub := "", ctx := "" }, { act := "DL 137/2014", art := "37", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "2", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "2", sub := "a", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "6", sub := "b", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "6", sub := "b", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "12", sub := "", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "13-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "5", sub := "n9", ctx := "" }, { act := "DL 159/2014", art := "26", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "2", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "2", sub := "a", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "10", sub := "b", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-23", refs := [{ act := "DL 159/2014", art := "26", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "13-A", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "2", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "13-B", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "2", sub := "a", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "13-A", sub := "b", ctx := "anexo" }] },
    { ctx := "anexo", label := "13-C", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "8", sub := "", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "12", sub := "", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "13-G", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13-D", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "5", sub := "n9", ctx := "" }, { act := "DL 159/2014", art := "26", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "13-E", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "13-F", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "2", sub := "a", ctx := "anexo" }] },
    { ctx := "anexo", label := "13-G", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "13-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13-H", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "5", sub := "n9", ctx := "" }, { act := "DL 159/2014", art := "26", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Lei 7/2009", art := "359", sub := "", ctx := "" }, { act := "Lei 7/2009", art := "367", sub := "", ctx := "" }, { act := "Lei 7/2009", art := "373", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-23", refs := [{ act := "Portaria 317-B/2021", art := "8", sub := "n6", ctx := "anexo" }, { act := "Portaria 317-B/2021", art := "8", sub := "n7", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-23", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-23", refs := [] }
] }

/-- DL 120/2021: Decreto-Lei n.º 120/2021 - Diário da República n.º 248/2021, Série I de 2021-12-24 -/
def a267752 : Act := { key := "DL 120/2021", title := "Decreto-Lei n.º 120/2021 - Diário da República n.º 248/2021, Série I de 2021-12-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-24", refs := [] }
] }

/-- DL 121/2021: Decreto-Lei n.º 121/2021 - Diário da República n.º 248/2021, Série I de 2021-12-24 -/
def a267753 : Act := { key := "DL 121/2021", title := "Decreto-Lei n.º 121/2021 - Diário da República n.º 248/2021, Série I de 2021-12-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-24", refs := [] }
] }

/-- Portaria 319/2021: Portaria n.º 319/2021 - Diário da República n.º 249/2021, Série I de 2021-12-27 -/
def a267761 : Act := { key := "Portaria 319/2021", title := "Portaria n.º 319/2021 - Diário da República n.º 249/2021, Série I de 2021-12-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-27", refs := [] }
] }

/-- Decreto do Presidente da República 117-A/2021: Decreto do Presidente da República n.º 117-A/2021 - Diário da República n.º 249/2021, 1º Suplemento, Série I de 2021-12-27 -/
def a267762 : Act := { key := "Decreto do Presidente da República 117-A/2021", title := "Decreto do Presidente da República n.º 117-A/2021 - Diário da República n.º 249/2021, 1º Suplemento, Série I de 2021-12-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-27", refs := [{ act := "DL 90/2015", art := "197", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-27", refs := [] }
] }

/-- Portaria 319-A/2021: Portaria n.º 319-A/2021 - Diário da República n.º 249/2021, 2º Suplemento, Série I de 2021-12-27 -/
def a267763 : Act := { key := "Portaria 319-A/2021", title := "Portaria n.º 319-A/2021 - Diário da República n.º 249/2021, 2º Suplemento, Série I de 2021-12-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-27", refs := [] }
] }

/-- Portaria 320/2021: Portaria n.º 320/2021 - Diário da República n.º 250/2021, Série I de 2021-12-28 -/
def a267771 : Act := { key := "Portaria 320/2021", title := "Portaria n.º 320/2021 - Diário da República n.º 250/2021, Série I de 2021-12-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-28", refs := [{ act := "Portaria 320/2021", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-28", refs := [] }
] }

/-- Portaria 321/2021: Portaria n.º 321/2021 - Diário da República n.º 250/2021, Série I de 2021-12-28 -/
def a267772 : Act := { key := "Portaria 321/2021", title := "Portaria n.º 321/2021 - Diário da República n.º 250/2021, Série I de 2021-12-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-28", refs := [{ act := "Portaria 321/2021", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-28", refs := [] }
] }

/-- DLR 39/2021/A: Decreto Legislativo Regional n.º 39/2021/A - Diário da República n.º 250/2021, Série I de 2021-12-28 -/
def a267773 : Act := { key := "DLR 39/2021/A", title := "Decreto Legislativo Regional n.º 39/2021/A - Diário da República n.º 250/2021, Série I de 2021-12-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-28", refs := [{ act := "DLR 39/2021/A", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-28", refs := [] }
] }

/-- DRR 32/2021/A: Decreto Regulamentar Regional n.º 32/2021/A - Diário da República n.º 250/2021, Série I de 2021-12-28 -/
def a267774 : Act := { key := "DRR 32/2021/A", title := "Decreto Regulamentar Regional n.º 32/2021/A - Diário da República n.º 250/2021, Série I de 2021-12-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2021-12-28", refs := [{ act := "Lei 2/2004", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2021-12-28", refs := [{ act := "DRR 32/2021/A", art := "45", sub := "n2/h", ctx := "anexo2" }, { act := "DRR 32/2021/A", art := "50", sub := "n3", ctx := "anexo2" }, { act := "DRR 32/2021/A", art := "50", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2021-12-28", refs := [{ act := "Lei 2/2004", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "34", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "35", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "36", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "37", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "37-A", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "38", status := .inForce, vigor := "2021-12-28", refs := [{ act := "Lei 2/2004", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "39", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "40", status := .inForce, vigor := "2021-12-28", refs := [{ act := "Lei 2/2004", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "41", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "42", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "43", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "44", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "45", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "46", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "47", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "48", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "49", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "50", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "51", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "52", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "53", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "54", status := .inForce, vigor := "2021-12-28", refs := [] },
    { ctx := "anexo2", label := "55", status := .inForce, vigor := "2021-12-28", refs := [] }
] }

/-- Lei 95/2021: Lei n.º 95/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29 -/
def a267776 : Act := { key := "Lei 95/2021", title := "Lei n.º 95/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 59/2019", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 95/2021", art := "4", sub := "n4", ctx := "decreto" }, { act := "Lei 95/2021", art := "4", sub := "n6", ctx := "decreto" }, { act := "Lei 95/2021", art := "16", sub := "", ctx := "decreto" }, { act := "Lei 95/2021", art := "18", sub := "", ctx := "decreto" }, { act := "Lei 95/2021", art := "20", sub := "", ctx := "decreto" }, { act := "Lei 95/2021", art := "22", sub := "", ctx := "decreto" }, { act := "Lei 95/2021", art := "6", sub := "n1/b", ctx := "decreto" }, { act := "Lei 95/2021", art := "6", sub := "n1/c", ctx := "decreto" }, { act := "Lei 95/2021", art := "6", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 59/2019", art := "29", sub := "", ctx := "" }, { act := "Lei 95/2021", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 95/2021", art := "5", sub := "n3", ctx := "decreto" }, { act := "Lei 95/2021", art := "5", sub := "n4", ctx := "decreto" }, { act := "Lei 95/2021", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 95/2021", art := "5", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 95/2021", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 95/2021", art := "3", sub := "n1/c", ctx := "decreto" }, { act := "Lei 95/2021", art := "3", sub := "n1/e", ctx := "decreto" }, { act := "Lei 95/2021", art := "3", sub := "n1/f", ctx := "decreto" }, { act := "Lei 95/2021", art := "3", sub := "n1/k", ctx := "decreto" }, { act := "Lei 95/2021", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 95/2021", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 59/2019", art := "13", sub := "", ctx := "" }, { act := "Lei 59/2019", art := "19", sub := "", ctx := "" }, { act := "Lei 59/2019", art := "16", sub := "", ctx := "" }, { act := "Lei 59/2019", art := "17", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 95/2021", art := "5", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-12-29", refs := [] }
] }

/-- Lei 96/2021: Lei n.º 96/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29 -/
def a267777 : Act := { key := "Lei 96/2021", title := "Lei n.º 96/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-12-29", refs := [] }
] }

/-- Portaria 323/2021: Portaria n.º 323/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29 -/
def a267783 : Act := { key := "Portaria 323/2021", title := "Portaria n.º 323/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Portaria 323/2021", art := "2", sub := "", ctx := "anexo" }, { act := "Portaria 323/2021", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2021-12-29", refs := [] }
] }

/-- Portaria 325/2021: Portaria n.º 325/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29 -/
def a267784 : Act := { key := "Portaria 325/2021", title := "Portaria n.º 325/2021 - Diário da República n.º 251/2021, Série I de 2021-12-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Lei 4-C/2020", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-29", refs := [] }
] }

/-- Portaria 325-A/2021: Portaria n.º 325-A/2021 - Diário da República n.º 251/2021, 1º Suplemento, Série I de 2021-12-29 -/
def a267785 : Act := { key := "Portaria 325-A/2021", title := "Portaria n.º 325-A/2021 - Diário da República n.º 251/2021, 1º Suplemento, Série I de 2021-12-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Portaria 325-A/2021", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-12-29", refs := [] }
] }

/-- Portaria 325-B/2021: Portaria n.º 325-B/2021 - Diário da República n.º 251/2021, 1º Suplemento, Série I de 2021-12-29 -/
def a267786 : Act := { key := "Portaria 325-B/2021", title := "Portaria n.º 325-B/2021 - Diário da República n.º 251/2021, 1º Suplemento, Série I de 2021-12-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-29", refs := [{ act := "DL 86/2019", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Portaria 325-B/2021", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2021-12-29", refs := [] }
] }

/-- Portaria 325-C/2021: Portaria n.º 325-C/2021 - Diário da República n.º 251/2021, 1º Suplemento, Série I de 2021-12-29 -/
def a267787 : Act := { key := "Portaria 325-C/2021", title := "Portaria n.º 325-C/2021 - Diário da República n.º 251/2021, 1º Suplemento, Série I de 2021-12-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-29", refs := [{ act := "DL 132/2019", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-29", refs := [{ act := "DL 132/2019", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-29", refs := [{ act := "Portaria 325-C/2021", art := "8", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-29", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-29", refs := [] }
] }

/-- Lei 97/2021: Lei n.º 97/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30 -/
def a267788 : Act := { key := "Lei 97/2021", title := "Lei n.º 97/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- DL 123/2021: Decreto-Lei n.º 123/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30 -/
def a267789 : Act := { key := "DL 123/2021", title := "Decreto-Lei n.º 123/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "4-A", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "4-B", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "4-C", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 38/2015", art := "86", sub := "n1/a", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "12-A", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "12-B", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DR 12/2012", art := "2", sub := "n2/g", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- DL 124/2021: Decreto-Lei n.º 124/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30 -/
def a267790 : Act := { key := "DL 124/2021", title := "Decreto-Lei n.º 124/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 94/2015", art := "36", sub := "n3", ctx := "" }, { act := "DL 94/2015", art := "36", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 124/2021", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- DL 126/2021: Decreto-Lei n.º 126/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30 -/
def a267791 : Act := { key := "DL 126/2021", title := "Decreto-Lei n.º 126/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 131/1995", art := "210-G", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 12/2021", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 126/2021", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 126/2021", art := "3", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 116/2008", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- Portaria 327/2021: Portaria n.º 327/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30 -/
def a267800 : Act := { key := "Portaria 327/2021", title := "Portaria n.º 327/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 119/2015", art := "79-A", sub := "", ctx := "" }, { act := "DL 116/2018", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- Portaria 328/2021: Portaria n.º 328/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30 -/
def a267801 : Act := { key := "Portaria 328/2021", title := "Portaria n.º 328/2021 - Diário da República n.º 252/2021, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "9", sub := "n9", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "9", sub := "n4", ctx := "anexo" }, { act := "Portaria 328/2021", art := "19", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "8", sub := "n6", ctx := "anexo" }, { act := "Portaria 328/2021", art := "3", sub := "n1/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "11", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "10", sub := "n5", ctx := "anexo" }, { act := "Portaria 328/2021", art := "20", sub := "", ctx := "anexo" }, { act := "Lei 5/2008", art := "26", sub := "", ctx := "" }, { act := "DL 52/2002", art := "3", sub := "", ctx := "" }, { act := "Portaria 285/2015", art := "5", sub := "n5", ctx := "" }, { act := "DR 3/2009", art := "13", sub := "n1", ctx := "" }, { act := "DL 78/1987", art := "277", sub := "n2", ctx := "" }, { act := "DL 78/1987", art := "282", sub := "n3", ctx := "" }, { act := "DL 78/1987", art := "277", sub := "n1", ctx := "" }, { act := "DL 78/1987", art := "280", sub := "n1", ctx := "" }, { act := "Lei 166/1999", art := "132", sub := "", ctx := "" }, { act := "DL 48/1995", art := "118", sub := "", ctx := "" }, { act := "Lei 62/2013", art := "142", sub := "", ctx := "" }, { act := "Lei 37/2015", art := "11", sub := "", ctx := "" }, { act := "Lei 4/2015", art := "220", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "12", sub := "n10", ctx := "anexo" }, { act := "Portaria 328/2021", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 328/2021", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "13", sub := "n3/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "20", sub := "", ctx := "anexo" }, { act := "Portaria 328/2021", art := "21", sub := "", ctx := "anexo" }, { act := "Portaria 328/2021", art := "26", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "21", sub := "", ctx := "anexo" }, { act := "Portaria 328/2021", art := "26", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328/2021", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- Portaria 328-A/2021: Portaria n.º 328-A/2021 - Diário da República n.º 252/2021, 1º Suplemento, Série I de 2021-12-30 -/
def a267802 : Act := { key := "Portaria 328-A/2021", title := "Portaria n.º 328-A/2021 - Diário da República n.º 252/2021, 1º Suplemento, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- Portaria 328-B/2021: Portaria n.º 328-B/2021 - Diário da República n.º 252/2021, 1º Suplemento, Série I de 2021-12-30 -/
def a267803 : Act := { key := "Portaria 328-B/2021", title := "Portaria n.º 328-B/2021 - Diário da República n.º 252/2021, 1º Suplemento, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-12-30", refs := [] }
] }

/-- Portaria 328-C/2021: Portaria n.º 328-C/2021 - Diário da República n.º 252/2021, 2º Suplemento, Série I de 2021-12-30 -/
def a267805 : Act := { key := "Portaria 328-C/2021", title := "Portaria n.º 328-C/2021 - Diário da República n.º 252/2021, 2º Suplemento, Série I de 2021-12-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 159/2014", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 159/2014", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328-C/2021", art := "5", sub := "n1/g", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 159/2014", art := "24", sub := "", ctx := "" }, { act := "Portaria 328-C/2021", art := "6", sub := "", ctx := "decreto" }, { act := "Portaria 328-C/2021", art := "4", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328-C/2021", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 159/2014", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 137/2014", art := "31", sub := "n1/m", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328-C/2021", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-30", refs := [{ act := "Portaria 328-C/2021", art := "10", sub := "", ctx := "decreto" }, { act := "Portaria 328-C/2021", art := "17", sub := "", ctx := "decreto" }, { act := "DL 159/2014", art := "11", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 159/2014", art := "11", sub := "", ctx := "" }, { act := "DL 159/2014", art := "21", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-12-30", refs := [{ act := "DL 159/2014", art := "24", sub := "", ctx := "" }, { act := "DL 159/2014", art := "26", sub := "", ctx := "" }, { act := "DL 195/2012", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2021-12-30", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2021-12-30", refs := [] }
] }

/-- Lei 99/2021: Lei n.º 99/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31 -/
def a267807 : Act := { key := "Lei 99/2021", title := "Lei n.º 99/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 55-A/2010", art := "141", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 27-A/2020", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 82-B/2014", art := "168", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 2/2020", art := "375", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 83-C/2013", art := "228", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 82-B/2014", art := "216", sub := "", ctx := "" }, { act := "Lei 22-A/2007", art := "2", sub := "n1/a", ctx := "" }, { act := "Lei 22-A/2007", art := "2", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 75-B/2020", art := "380", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- RAR 376/2021: Resolução da Assembleia da República n.º 376/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31 -/
def a267808 : Act := { key := "RAR 376/2021", title := "Resolução da Assembleia da República n.º 376/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 376/2021", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 376/2021", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 376/2021", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "7", sub := "n2", ctx := "decreto" }, { act := "RAR 376/2021", art := "19", sub := "", ctx := "decreto" }, { act := "RAR 376/2021", art := "4", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 376/2021", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-31", refs := [{ act := "RAR 376/2021", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- Portaria 329/2021: Portaria n.º 329/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31 -/
def a267819 : Act := { key := "Portaria 329/2021", title := "Portaria n.º 329/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- Portaria 330/2021: Portaria n.º 330/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31 -/
def a267820 : Act := { key := "Portaria 330/2021", title := "Portaria n.º 330/2021 - Diário da República n.º 253/2021, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- Lei 99-A/2021: Lei n.º 99-A/2021 - Diário da República n.º 253/2021, 1º Suplemento, Série I de 2021-12-31 -/
def a267821 : Act := { key := "Lei 99-A/2021", title := "Lei n.º 99-A/2021 - Diário da República n.º 253/2021, 1º Suplemento, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 486/1999", art := "89", sub := "", ctx := "" }, { act := "DL 486/1999", art := "209", sub := "", ctx := "" }, { act := "DL 486/1999", art := "265", sub := "", ctx := "" }, { act := "DL 486/1999", art := "269", sub := "", ctx := "" }, { act := "DL 486/1999", art := "64-A", sub := "", ctx := "" }, { act := "DL 486/1999", art := "406", sub := "n2", ctx := "" }, { act := "DL 486/1999", art := "406", sub := "n4", ctx := "" }, { act := "DL 222/1999", art := "17", sub := "n1/e", ctx := "" }, { act := "Lei 5/2002", art := "14", sub := "n4", ctx := "" }, { act := "Lei 140/2015", art := "130", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- DL 126-A/2021: Decreto-Lei n.º 126-A/2021 - Diário da República n.º 253/2021, 1º Suplemento, Série I de 2021-12-31 -/
def a267822 : Act := { key := "DL 126-A/2021", title := "Decreto-Lei n.º 126-A/2021 - Diário da República n.º 253/2021, 1º Suplemento, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 64/2007", art := "19-A", sub := "", ctx := "" }, { act := "DL 64/2007", art := "15-B", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 92/2010", art := "11", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "5-A", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "4", sub := "n1", ctx := "anexo" }, { act := "DL 126-A/2021", art := "4", sub := "n2", ctx := "anexo" }, { act := "DL 126-A/2021", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8-A", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "10-A", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "37", sub := "", ctx := "anexo" }, { act := "DL 126-A/2021", art := "38", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "26", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 113/2009", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "15-A", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "15-B", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "18", sub := "", ctx := "anexo" }, { act := "DL 126-A/2021", art := "18-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "13", sub := "n2", ctx := "anexo" }, { act := "DL 126-A/2021", art := "10-A", sub := "n2", ctx := "anexo" }, { act := "DL 126-A/2021", art := "8-A", sub := "", ctx := "anexo" }, { act := "DL 126-A/2021", art := "25", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "17-A", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "15-A", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "18-A", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "15", sub := "b", ctx := "anexo" }, { act := "DL 126-A/2021", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "19-A", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "30", sub := "n2/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "13", sub := "", ctx := "anexo" }, { act := "DL 126-A/2021", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "31", sub := "", ctx := "anexo" }, { act := "DL 126-A/2021", art := "32", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "12", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "39-A", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39-B", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39-C", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39-D", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "27", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "39-E", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "39-B", sub := "", ctx := "anexo" }, { act := "DL 126-A/2021", art := "39-D", sub := "", ctx := "anexo" }, { act := "DL 126-A/2021", art := "39-B", sub := "a", ctx := "anexo" }, { act := "DL 126-A/2021", art := "39-B", sub := "b", ctx := "anexo" }, { act := "DL 126-A/2021", art := "39-B", sub := "k", ctx := "anexo" }, { act := "DL 126-A/2021", art := "39-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "39-F", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 126-A/2021", art := "39", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "39-G", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39-H", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39-I", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39-J", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "39-K", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 92/2010", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "41-A", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 37/2014", art := "4", sub := "", ctx := "" }, { act := "DL 135/1999", art := "28-A", sub := "", ctx := "" }, { act := "Lei 37/2014", art := "4-A", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 4/2007", art := "108", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- DL 126-B/2021: Decreto-Lei n.º 126-B/2021 - Diário da República n.º 253/2021, 2º Suplemento, Série I de 2021-12-31 -/
def a267823 : Act := { key := "DL 126-B/2021", title := "Decreto-Lei n.º 126-B/2021 - Diário da República n.º 253/2021, 2º Suplemento, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2021-12-31", refs := [] }
] }

/-- DL 126-C/2021: Decreto-Lei n.º 126-C/2021 - Diário da República n.º 253/2021, 2º Suplemento, Série I de 2021-12-31 -/
def a267824 : Act := { key := "DL 126-C/2021", title := "Decreto-Lei n.º 126-C/2021 - Diário da República n.º 253/2021, 2º Suplemento, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- Portaria 331-A/2021: Portaria n.º 331-A/2021 - Diário da República n.º 253/2021, 2º Suplemento, Série I de 2021-12-31 -/
def a267825 : Act := { key := "Portaria 331-A/2021", title := "Portaria n.º 331-A/2021 - Diário da República n.º 253/2021, 2º Suplemento, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 13/2015", art := "3", sub := "", ctx := "" }, { act := "DL 13/2015", art := "11", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 76/2018", art := "22", sub := "n2", ctx := "" }, { act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 178/2012", art := "6", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "4", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "3", sub := "n1/d", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/j", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/l", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/m", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "3", sub := "n1/d", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/j", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/l", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/m", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "6", sub := "n3/a", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "6", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "3", sub := "n1/d", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/j", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/l", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/m", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "12", sub := "", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "20", sub := "", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/d", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/j", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/l", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1/m", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Lei 7/2009", art := "140", sub := "n2/a", ctx := "" }, { act := "Lei 7/2009", art := "140", sub := "n2/d", ctx := "" }, { act := "Lei 7/2009", art := "394", sub := "n3/a", ctx := "" }, { act := "Lei 7/2009", art := "394", sub := "n3/b", ctx := "" }, { act := "Lei 7/2009", art := "394", sub := "n3/d", ctx := "" }, { act := "Lei 7/2009", art := "389", sub := "", ctx := "" }, { act := "Lei 7/2009", art := "394", sub := "n3/c", ctx := "" }, { act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "15", sub := "", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "20", sub := "", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "19", sub := "n12", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "23", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "19", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2021-12-31", refs := [{ act := "Portaria 331-A/2021", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n1", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "3", sub := "n7", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "15", sub := "", ctx := "anexo" }, { act := "Portaria 331-A/2021", art := "15", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

/-- Portaria 331-C/2021: Portaria n.º 331-C/2021 - Diário da República n.º 253/2021, 3º Suplemento, Série I de 2021-12-31 -/
def a267826 : Act := { key := "Portaria 331-C/2021", title := "Portaria n.º 331-C/2021 - Diário da República n.º 253/2021, 3º Suplemento, Série I de 2021-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-12-31", refs := [{ act := "DL 398/1998", art := "59", sub := "n3/o", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-12-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-12-31", refs := [] }
] }

end PtLaw.Acts