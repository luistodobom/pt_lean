import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- RAR 88/2009: Resolução da Assembleia da República n.º 88/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15. -/
def a245921 : Act := { key := "RAR 88/2009", title := "Resolução da Assembleia da República n.º 88/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "24", sub := "n5", ctx := "decreto" }, { act := "RAR 88/2009", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "11", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "21", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "27", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "35", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "25", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "29", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "29", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "3", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "6", sub := "n1/b", ctx := "decreto" }, { act := "RAR 88/2009", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "9", sub := "n3", ctx := "decreto" }, { act := "RAR 88/2009", art := "27", sub := "n9/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "4", sub := "n2", ctx := "decreto" }, { act := "RAR 88/2009", art := "6", sub := "n3", ctx := "decreto" }, { act := "RAR 88/2009", art := "9", sub := "n4", ctx := "decreto" }, { act := "RAR 88/2009", art := "10", sub := "n3", ctx := "decreto" }, { act := "RAR 88/2009", art := "11", sub := "n3", ctx := "decreto" }, { act := "RAR 88/2009", art := "14", sub := "n3", ctx := "decreto" }, { act := "RAR 88/2009", art := "22", sub := "n2", ctx := "decreto" }, { act := "RAR 88/2009", art := "29", sub := "n4", ctx := "decreto" }, { act := "RAR 88/2009", art := "41", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 88/2009", art := "36", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "37", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "40", sub := "", ctx := "decreto" }, { act := "RAR 88/2009", art := "42", sub := "", ctx := "decreto" }] }
] }

/-- RAR 89/2009: Resolução da Assembleia da República n.º 89/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15. -/
def a245922 : Act := { key := "RAR 89/2009", title := "Resolução da Assembleia da República n.º 89/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n1/g", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n2/l", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "15", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n2/g", ctx := "decreto" }, { act := "RAR 89/2009", art := "11", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n1/e", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n3/j", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "13", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n3/l", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "23", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "13", sub := "n3", ctx := "decreto" }, { act := "RAR 89/2009", art := "20", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "21", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "1", sub := "n5", ctx := "decreto" }, { act := "RAR 89/2009", art := "12", sub := "n3", ctx := "decreto" }, { act := "RAR 89/2009", art := "12", sub := "n5", ctx := "decreto" }, { act := "RAR 89/2009", art := "11", sub := "n1", ctx := "decreto" }, { act := "RAR 89/2009", art := "11", sub := "n3", ctx := "decreto" }, { act := "RAR 89/2009", art := "2", sub := "n5", ctx := "decreto" }, { act := "RAR 89/2009", art := "19", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "21", sub := "n1", ctx := "decreto" }, { act := "RAR 89/2009", art := "21", sub := "n3", ctx := "decreto" }, { act := "RAR 89/2009", art := "1", sub := "n6", ctx := "decreto" }, { act := "RAR 89/2009", art := "14", sub := "n2", ctx := "decreto" }, { act := "RAR 89/2009", art := "7", sub := "n4", ctx := "decreto" }, { act := "RAR 89/2009", art := "13", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "13", sub := "n2", ctx := "decreto" }, { act := "RAR 89/2009", art := "15", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "5", sub := "n2", ctx := "decreto" }, { act := "RAR 89/2009", art := "18", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "11", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n3/g", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n1/e", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n3/j", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n2/c", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n3/o", ctx := "decreto" }, { act := "RAR 89/2009", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n2/e", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n2/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n2/b", ctx := "decreto" }, { act := "RAR 89/2009", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n3/h", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n3", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n3/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n3/k", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n3/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n2/i", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n1/c", ctx := "decreto" }, { act := "RAR 89/2009", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n2/j", ctx := "decreto" }, { act := "RAR 89/2009", art := "6", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "1", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "1", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "1", sub := "n5", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n1/g", ctx := "anexo" }, { act := "RAR 89/2009", art := "1", sub := "n6", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "l", ctx := "anexo" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "2", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/a", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/b", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/c", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/d", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/e", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/f", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/g", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n1/h", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n3", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n5", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/g", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n6", ctx := "anexo" }, { act := "RAR 89/2009", art := "11", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "3", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "3", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "3", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "3", sub := "n2/a", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/e", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n1/e", ctx := "anexo" }, { act := "RAR 89/2009", art := "3", sub := "n2/b", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/k", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/j", ctx := "anexo" }, { act := "RAR 89/2009", art := "3", sub := "n2/c", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "4", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "4", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "4", sub := "n5", ctx := "anexo" }, { act := "RAR 89/2009", art := "4", sub := "n6", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "5", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "5", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/m", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/l", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "6", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n1/b", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n1/e", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n1/g", ctx := "anexo" }, { act := "RAR 89/2009", art := "1", sub := "n5", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/b", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/c", ctx := "anexo" }, { act := "RAR 89/2009", art := "11", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/d", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "11", sub := "n3", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "n5", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/l", ctx := "anexo" }, { act := "RAR 89/2009", art := "1", sub := "n6", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/d", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/e", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/f", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/g", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/i", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/j", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/k", ctx := "anexo" }, { act := "RAR 89/2009", art := "15", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/o", ctx := "anexo" }, { act := "RAR 89/2009", art := "11", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "7", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "7", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "7", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "8", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "8", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "8", sub := "n1/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "9", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "9", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "9", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "9", sub := "n2/c", ctx := "anexo" }, { act := "RAR 89/2009", art := "9", sub := "n2/g", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/k", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/j", ctx := "anexo" }, { act := "RAR 89/2009", art := "9", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "10", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "10", sub := "n3", ctx := "anexo" }, { act := "RAR 89/2009", art := "10", sub := "n4", ctx := "anexo" }, { act := "RAR 89/2009", art := "10", sub := "n6", ctx := "anexo" }, { act := "RAR 89/2009", art := "10", sub := "n7", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "11", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "11", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/i", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/c", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/o", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/e", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/f", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "12", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "12", sub := "n3", ctx := "anexo" }, { act := "RAR 89/2009", art := "12", sub := "n4/b", ctx := "anexo" }, { act := "RAR 89/2009", art := "12", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "13", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "13", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "13", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "14", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "14", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "14", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "15", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "15", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "15", sub := "n3", ctx := "anexo" }, { act := "RAR 89/2009", art := "15", sub := "n4", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/l", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/k", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "18", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "18", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/n", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n3/m", ctx := "anexo" }, { act := "RAR 89/2009", art := "18", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "19", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "19", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "19", sub := "n2", ctx := "anexo" }, { act := "RAR 89/2009", art := "19", sub := "n3", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/d", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/i", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "20", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "21", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "21", sub := "n1", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/e", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n2/j", ctx := "anexo" }, { act := "RAR 89/2009", art := "21", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "22", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "23", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "n1/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "24", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "24", sub := "e", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "25", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "25", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 89/2009", art := "26", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "1", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "2", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "3", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "13", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "14", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "4", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "5", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "6", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "7", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "8", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "9", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "10", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "11", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "12", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "15", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "16", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "13", sub := "b", ctx := "anexo" }, { act := "RAR 89/2009", art := "14", sub := "c", ctx := "anexo" }, { act := "RAR 89/2009", art := "17", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "18", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "19", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "20", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "22", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "21", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "23", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "24", sub := "", ctx := "anexo" }, { act := "RAR 89/2009", art := "25", sub := "", ctx := "anexo" }] }
] }

/-- RAR 90/2009: Resolução da Assembleia da República n.º 90/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15. -/
def a245923 : Act := { key := "RAR 90/2009", title := "Resolução da Assembleia da República n.º 90/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 90/2009", art := "10", sub := "", ctx := "decreto" }, { act := "RAR 90/2009", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 90/2009", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 90/2009", art := "5", sub := "", ctx := "decreto" }, { act := "RAR 90/2009", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 90/2009", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 90/2009", art := "6", sub := "n5", ctx := "decreto" }, { act := "RAR 90/2009", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-15", refs := [] }
] }

/-- RAR 91/2009: Resolução da Assembleia da República n.º 91/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15. -/
def a245924 : Act := { key := "RAR 91/2009", title := "Resolução da Assembleia da República n.º 91/2009 - Diário da República n.º 179/2009, Série I de 2009-09-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 91/2009", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 91/2009", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 91/2009", art := "5", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 91/2009", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2009-09-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2009-09-15", refs := [{ act := "RAR 91/2009", art := "9", sub := "", ctx := "decreto" }, { act := "RAR 91/2009", art := "10", sub := "", ctx := "decreto" }, { act := "RAR 91/2009", art := "11", sub := "", ctx := "decreto" }] }
] }

/-- Lei 111/2009: Lei n.º 111/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245932 : Act := { key := "Lei 111/2009", title := "Lei n.º 111/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "6", sub := "", ctx := "decreto" }, { act := "Lei 111/2009", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "6", sub := "n8", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "6", sub := "", ctx := "decreto" }, { act := "Lei 111/2009", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "6", sub := "", ctx := "anexo" }, { act := "Lei 111/2009", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "6", sub := "n8", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "13", sub := "n3/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "31-A", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "13", sub := "n3/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "6", sub := "", ctx := "anexo" }, { act := "Lei 111/2009", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "58", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "59", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "60", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "61", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "62", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "63", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "64", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "65", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "66", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "67", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "68", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "69", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "70", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "62", sub := "n3", ctx := "anexo" }, { act := "Lei 111/2009", art := "62", sub := "n4", ctx := "anexo" }, { act := "Lei 111/2009", art := "62", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "71", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Lei 111/2009", art := "65", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "72", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "73", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "74", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "75", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "76", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "77", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "78", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "79", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "80", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "81", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "82", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "83", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "84", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "85", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "86", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "87", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "88", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "89", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "90", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "91", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "92", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "93", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "94", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "95", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "96", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "97", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "98", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "99", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "100", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "101", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "anexo", label := "102", status := .inForce, vigor := "2009-09-16", refs := [] }
] }

/-- DL 238/2009: Decreto-Lei n.º 238/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245933 : Act := { key := "DL 238/2009", title := "Decreto-Lei n.º 238/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-16", refs := [{ act := "DL 498/1972", art := "43", sub := "", ctx := "" }] }
] }

/-- Portaria 1065/2009: Portaria n.º 1065/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245934 : Act := { key := "Portaria 1065/2009", title := "Portaria n.º 1065/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Portaria 1065/2009", art := "1", sub := "", ctx := "decreto" }, { act := "Portaria 1065/2009", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-16", refs := [{ act := "Portaria 1065/2009", art := "7", sub := "", ctx := "decreto" }] }
] }

/-- DL 242/2009: Decreto-Lei n.º 242/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245935 : Act := { key := "DL 242/2009", title := "Decreto-Lei n.º 242/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-16", refs := [] }
] }

/-- DL 241/2009: Decreto-Lei n.º 241/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245936 : Act := { key := "DL 241/2009", title := "Decreto-Lei n.º 241/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "2009-09-16", refs := [] }
] }

/-- Portaria 1064/2009: Portaria n.º 1064/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245937 : Act := { key := "Portaria 1064/2009", title := "Portaria n.º 1064/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2009-09-16", refs := [] }
] }

/-- Portaria 1063/2009: Portaria n.º 1063/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245938 : Act := { key := "Portaria 1063/2009", title := "Portaria n.º 1063/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2009-09-16", refs := [] }
] }

/-- Portaria 1062/2009: Portaria n.º 1062/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245939 : Act := { key := "Portaria 1062/2009", title := "Portaria n.º 1062/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2009-09-16", refs := [] }
] }

/-- DL 240/2009: Decreto-Lei n.º 240/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16. -/
def a245940 : Act := { key := "DL 240/2009", title := "Decreto-Lei n.º 240/2009 - Diário da República n.º 180/2009, Série I de 2009-09-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-16", refs := [{ act := "DL 94/1998", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-16", refs := [{ act := "DL 240/2009", art := "4", sub := "n1", ctx := "decreto" }, { act := "DL 240/2009", art := "5", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 243/2009: Decreto-Lei n.º 243/2009 - Diário da República n.º 181/2009, Série I de 2009-09-17. -/
def a245950 : Act := { key := "DL 243/2009", title := "Decreto-Lei n.º 243/2009 - Diário da República n.º 181/2009, Série I de 2009-09-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2009-09-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2009-09-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2009-09-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2009-09-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2009-09-17", refs := [] }
] }

/-- Portaria 1067/2009: Portaria n.º 1067/2009 - Diário da República n.º 182/2009, Série I de 2009-09-18. -/
def a245965 : Act := { key := "Portaria 1067/2009", title := "Portaria n.º 1067/2009 - Diário da República n.º 182/2009, Série I de 2009-09-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-18", refs := [] }
] }

/-- Portaria 1068/2009: Portaria n.º 1068/2009 - Diário da República n.º 182/2009, Série I de 2009-09-18. -/
def a245966 : Act := { key := "Portaria 1068/2009", title := "Portaria n.º 1068/2009 - Diário da República n.º 182/2009, Série I de 2009-09-18.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-18", refs := [{ act := "Portaria 1068/2009", art := "19", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-18", refs := [{ act := "Portaria 1068/2009", art := "10", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2009-09-18", refs := [{ act := "Portaria 1068/2009", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-18", refs := [{ act := "Portaria 1068/2009", art := "19", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-18", refs := [{ act := "Portaria 1068/2009", art := "20", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-18", refs := [{ act := "Portaria 1068/2009", art := "19", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-18", refs := [] }
] }

/-- Portaria 1069/2009: Portaria n.º 1069/2009 - Diário da República n.º 182/2009, Série I de 2009-09-18. -/
def a245967 : Act := { key := "Portaria 1069/2009", title := "Portaria n.º 1069/2009 - Diário da República n.º 182/2009, Série I de 2009-09-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-18", refs := [] }
] }

/-- Lei 114/2009: Lei n.º 114/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245982 : Act := { key := "Lei 114/2009", title := "Lei n.º 114/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1097/2009: Portaria n.º 1097/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245985 : Act := { key := "Portaria 1097/2009", title := "Portaria n.º 1097/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1096/2009: Portaria n.º 1096/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245986 : Act := { key := "Portaria 1096/2009", title := "Portaria n.º 1096/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1095/2009: Portaria n.º 1095/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245987 : Act := { key := "Portaria 1095/2009", title := "Portaria n.º 1095/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1094/2009: Portaria n.º 1094/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245988 : Act := { key := "Portaria 1094/2009", title := "Portaria n.º 1094/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1093/2009: Portaria n.º 1093/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245989 : Act := { key := "Portaria 1093/2009", title := "Portaria n.º 1093/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1092/2009: Portaria n.º 1092/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245990 : Act := { key := "Portaria 1092/2009", title := "Portaria n.º 1092/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1086/2009: Portaria n.º 1086/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245992 : Act := { key := "Portaria 1086/2009", title := "Portaria n.º 1086/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1087/2009: Portaria n.º 1087/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245993 : Act := { key := "Portaria 1087/2009", title := "Portaria n.º 1087/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-22", refs := [{ act := "Lei 59/2008", art := "6", sub := "n2", ctx := "" }, { act := "Lei 64-A/2008", art := "29", sub := "n9", ctx := "" }] }
] }

/-- DL 244/2009: Decreto-Lei n.º 244/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245994 : Act := { key := "DL 244/2009", title := "Decreto-Lei n.º 244/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- DL 245/2009: Decreto-Lei n.º 245/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245995 : Act := { key := "DL 245/2009", title := "Decreto-Lei n.º 245/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- DL 246/2009: Decreto-Lei n.º 246/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245996 : Act := { key := "DL 246/2009", title := "Decreto-Lei n.º 246/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1088/2009: Portaria n.º 1088/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245997 : Act := { key := "Portaria 1088/2009", title := "Portaria n.º 1088/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1089/2009: Portaria n.º 1089/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245998 : Act := { key := "Portaria 1089/2009", title := "Portaria n.º 1089/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1090/2009: Portaria n.º 1090/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a245999 : Act := { key := "Portaria 1090/2009", title := "Portaria n.º 1090/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- Portaria 1091/2009: Portaria n.º 1091/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22. -/
def a246000 : Act := { key := "Portaria 1091/2009", title := "Portaria n.º 1091/2009 - Diário da República n.º 184/2009, Série I de 2009-09-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-22", refs := [] }
] }

/-- DL 253/2009: Decreto-Lei n.º 253/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23. -/
def a246008 : Act := { key := "DL 253/2009", title := "Decreto-Lei n.º 253/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 253/2009", art := "13", sub := "n1/a", ctx := "anexo" }, { act := "DL 253/2009", art := "13", sub := "n1/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 253/2009", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 253/2009", art := "13", sub := "n1/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 253/2009", art := "11", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-23", refs := [] }
] }

/-- Portaria 1098/2009: Portaria n.º 1098/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23. -/
def a246009 : Act := { key := "Portaria 1098/2009", title := "Portaria n.º 1098/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-23", refs := [{ act := "Portaria 1098/2009", art := "1", sub := "a", ctx := "decreto" }, { act := "Portaria 1098/2009", art := "1", sub := "j", ctx := "decreto" }, { act := "Portaria 1098/2009", art := "1", sub := "l", ctx := "decreto" }, { act := "Portaria 1098/2009", art := "1", sub := "u", ctx := "decreto" }, { act := "Portaria 1098/2009", art := "1", sub := "v", ctx := "decreto" }, { act := "Portaria 1098/2009", art := "1", sub := "ff", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-23", refs := [] }
] }

/-- DL 252/2009: Decreto-Lei n.º 252/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23. -/
def a246010 : Act := { key := "DL 252/2009", title := "Decreto-Lei n.º 252/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "12", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "12", sub := "", ctx := "anexo" }, { act := "DL 252/2009", art := "14", sub := "", ctx := "anexo" }, { act := "DL 252/2009", art := "17", sub := "", ctx := "anexo" }, { act := "DL 252/2009", art := "14", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "9", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "13", sub := "n2", ctx := "anexo" }, { act := "DL 252/2009", art := "13", sub := "n3/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "17", sub := "", ctx := "anexo" }, { act := "DL 252/2009", art := "13", sub := "n3/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "12", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "13", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 252/2009", art := "9", sub := "n2", ctx := "anexo" }, { act := "DL 252/2009", art := "17", sub := "n2", ctx := "anexo" }] }
] }

/-- DL 249/2009: Decreto-Lei n.º 249/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23. -/
def a246015 : Act := { key := "DL 249/2009", title := "Decreto-Lei n.º 249/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 162/2014", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 215/1989", art := "41", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 249/2009", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 249/2009", art := "4", sub := "n1", ctx := "anexo" }, { act := "DL 249/2009", art := "8", sub := "n1", ctx := "anexo" }, { act := "DL 249/2009", art := "8", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 249/2009", art := "5", sub := "", ctx := "anexo" }, { act := "DL 215/1989", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 249/2009", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 398/1998", art := "35", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 215/1989", art := "41", sub := "n1", ctx := "" }, { act := "Lei 2/2014", art := "83", sub := "n1/a", ctx := "" }, { act := "DL 249/2009", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 249/2009", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 249/2009", art := "9", sub := "", ctx := "anexo" }, { act := "DL 249/2009", art := "13", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 215/1989", art := "41", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2009-09-23", refs := [{ act := "Lei 82-E/2014", art := "16", sub := "n1/b", ctx := "" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2009-09-23", refs := [{ act := "Lei 82-E/2014", art := "18", sub := "n1", ctx := "" }, { act := "Lei 82-E/2014", art := "18", sub := "", ctx := "" }, { act := "Lei 82-E/2014", art := "25", sub := "n2", ctx := "" }, { act := "Lei 82-E/2014", art := "72", sub := "n3", ctx := "" }, { act := "Lei 82-E/2014", art := "72", sub := "n4", ctx := "" }, { act := "Lei 82-E/2014", art := "72", sub := "n5", ctx := "" }, { act := "Lei 82-E/2014", art := "72", sub := "n6", ctx := "" }] }
] }

/-- DL 250/2009: Decreto-Lei n.º 250/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23. -/
def a246016 : Act := { key := "DL 250/2009", title := "Decreto-Lei n.º 250/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2009-09-23", refs := [] }
] }

/-- DL 251/2009: Decreto-Lei n.º 251/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23. -/
def a246017 : Act := { key := "DL 251/2009", title := "Decreto-Lei n.º 251/2009 - Diário da República n.º 185/2009, Série I de 2009-09-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-23", refs := [{ act := "DL 251/2009", art := "4", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2009-09-23", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2009-09-23", refs := [] }
] }

/-- Portaria 1099/2009: Portaria n.º 1099/2009 - Diário da República n.º 186/2009, Série I de 2009-09-24. -/
def a246021 : Act := { key := "Portaria 1099/2009", title := "Portaria n.º 1099/2009 - Diário da República n.º 186/2009, Série I de 2009-09-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-24", refs := [{ act := "DL 37/2008", art := "17", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-24", refs := [{ act := "DL 37/2008", art := "14", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-24", refs := [{ act := "DL 37/2008", art := "35", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-24", refs := [] }
] }

/-- Decreto 23/2009: Decreto n.º 23/2009 - Diário da República n.º 186/2009, Série I de 2009-09-24. -/
def a246025 : Act := { key := "Decreto 23/2009", title := "Decreto n.º 23/2009 - Diário da República n.º 186/2009, Série I de 2009-09-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-24", refs := [] }
] }

/-- Portaria 1106/2009: Portaria n.º 1106/2009 - Diário da República n.º 186/2009, Série I de 2009-09-24. -/
def a246031 : Act := { key := "Portaria 1106/2009", title := "Portaria n.º 1106/2009 - Diário da República n.º 186/2009, Série I de 2009-09-24.", articles := [
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2009-09-24", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2009-09-24", refs := [] }
] }

/-- Portaria 1107-A/2009: Portaria n.º 1107-A/2009 - Diário da República n.º 186/2009, 1º Suplemento, Série I de 2009-09-24. -/
def a246032 : Act := { key := "Portaria 1107-A/2009", title := "Portaria n.º 1107-A/2009 - Diário da República n.º 186/2009, 1º Suplemento, Série I de 2009-09-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2009-09-24", refs := [] }
] }

/-- RCM 103/2009: Resolução do Conselho de Ministros n.º 103/2009 - Diário da República n.º 187/2009, Série I de 2009-09-25. -/
def a246036 : Act := { key := "RCM 103/2009", title := "Resolução do Conselho de Ministros n.º 103/2009 - Diário da República n.º 187/2009, Série I de 2009-09-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-25", refs := [{ act := "RCM 103/2009", art := "17", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-25", refs := [{ act := "RCM 103/2009", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-25", refs := [{ act := "RCM 103/2009", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2009-09-25", refs := [{ act := "RCM 103/2009", art := "17", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2009-09-25", refs := [{ act := "RCM 103/2009", art := "16", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2009-09-25", refs := [{ act := "RCM 103/2009", art := "14", sub := "", ctx := "" }, { act := "RCM 103/2009", art := "15", sub := "", ctx := "" }, { act := "RCM 103/2009", art := "16", sub := "n2", ctx := "decreto" }, { act := "RCM 103/2009", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2009-09-25", refs := [{ act := "Lei 58/2005", art := "64", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2009-09-25", refs := [{ act := "DL 380/1999", art := "97", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2009-09-25", refs := [{ act := "DL 380/1999", art := "98", sub := "n1", ctx := "" }, { act := "DL 380/1999", art := "98", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2009-09-25", refs := [] }
] }

/-- Portaria 1108/2009: Portaria n.º 1108/2009 - Diário da República n.º 187/2009, Série I de 2009-09-25. -/
def a246038 : Act := { key := "Portaria 1108/2009", title := "Portaria n.º 1108/2009 - Diário da República n.º 187/2009, Série I de 2009-09-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-25", refs := [] }
] }

/-- Portaria 1109/2009: Portaria n.º 1109/2009 - Diário da República n.º 187/2009, Série I de 2009-09-25. -/
def a246039 : Act := { key := "Portaria 1109/2009", title := "Portaria n.º 1109/2009 - Diário da República n.º 187/2009, Série I de 2009-09-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-25", refs := [] }
] }

/-- DL 261/2009: Decreto-Lei n.º 261/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28. -/
def a246043 : Act := { key := "DL 261/2009", title := "Decreto-Lei n.º 261/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2009-09-28", refs := [] }
] }

/-- Portaria 1112/2009: Portaria n.º 1112/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28. -/
def a246045 : Act := { key := "Portaria 1112/2009", title := "Portaria n.º 1112/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-28", refs := [{ act := "Portaria 1112/2009", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-28", refs := [{ act := "Portaria 1112/2009", art := "11", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-28", refs := [{ act := "Portaria 1112/2009", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-28", refs := [{ act := "Portaria 1112/2009", art := "5", sub := "", ctx := "decreto" }] }
] }

/-- DL 264/2009: Decreto-Lei n.º 264/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28. -/
def a246046 : Act := { key := "DL 264/2009", title := "Decreto-Lei n.º 264/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "19", sub := "", ctx := "decreto" }, { act := "DL 264/2009", art := "7", sub := "n2/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "19", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "13", sub := "n3", ctx := "decreto" }, { act := "Lei 27/2006", art := "46", sub := "n2", ctx := "" }, { act := "Lei 5/2004", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "10", sub := "n3", ctx := "decreto" }, { act := "DL 264/2009", art := "10", sub := "n1/b", ctx := "decreto" }, { act := "DL 264/2009", art := "10", sub := "n1/c", ctx := "decreto" }, { act := "DL 264/2009", art := "10", sub := "n1/i", ctx := "decreto" }, { act := "DL 264/2009", art := "10", sub := "n1/j", ctx := "decreto" }, { act := "DL 264/2009", art := "23", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "7", sub := "n1", ctx := "anexo" }, { act := "DL 264/2009", art := "8", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "19", sub := "", ctx := "anexo" }, { act := "DL 264/2009", art := "7", sub := "n2/e", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "13", sub := "", ctx := "anexo" }, { act := "DL 264/2009", art := "15", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "13", sub := "", ctx := "anexo" }, { act := "DL 264/2009", art := "13", sub := "n3", ctx := "anexo" }, { act := "Lei 27/2006", art := "46", sub := "n2", ctx := "" }, { act := "Lei 5/2004", art := "5", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2009-09-28", refs := [{ act := "DL 264/2009", art := "3", sub := "n2", ctx := "anexo" }, { act := "DL 264/2009", art := "5", sub := "n3", ctx := "anexo" }, { act := "DL 264/2009", art := "7", sub := "n1", ctx := "anexo" }, { act := "DL 264/2009", art := "8", sub := "n2", ctx := "anexo" }, { act := "DL 264/2009", art := "8", sub := "n3", ctx := "anexo" }, { act := "DL 264/2009", art := "10", sub := "n3", ctx := "anexo" }, { act := "DL 264/2009", art := "10", sub := "n1/b", ctx := "anexo" }, { act := "DL 264/2009", art := "10", sub := "n1/c", ctx := "anexo" }, { act := "DL 264/2009", art := "10", sub := "n1/i", ctx := "anexo" }, { act := "DL 264/2009", art := "10", sub := "n1/j", ctx := "anexo" }, { act := "DL 264/2009", art := "23", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "28-A", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2009-09-28", refs := [] }
] }

/-- Portaria 1113/2009: Portaria n.º 1113/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28. -/
def a246047 : Act := { key := "Portaria 1113/2009", title := "Portaria n.º 1113/2009 - Diário da República n.º 188/2009, Série I de 2009-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-28", refs := [] }
] }

/-- RAR 92-A/2009: Resolução da Assembleia da República n.º 92-A/2009 - Diário da República n.º 188/2009, 1º Suplemento, Série I de 2009-09-28. -/
def a246049 : Act := { key := "RAR 92-A/2009", title := "Resolução da Assembleia da República n.º 92-A/2009 - Diário da República n.º 188/2009, 1º Suplemento, Série I de 2009-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "13-A", status := .inForce, vigor := "2009-09-28", refs := [{ act := "RAR 92-A/2009", art := "14", sub := "n2", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "14", sub := "n3", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "14", sub := "n4", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2009-09-28", refs := [{ act := "RAR 92-A/2009", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2009-09-28", refs := [{ act := "RAR 92-A/2009", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "26-A", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2009-09-28", refs := [{ act := "RAR 92-A/2009", art := "33", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2009-09-28", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "2009-09-28", refs := [{ act := "RAR 92-A/2009", art := "44", sub := "", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "9", sub := "n1", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "10", sub := "n3", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "1", sub := "l", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "2009-09-28", refs := [{ act := "RAR 92-A/2009", art := "37", sub := "n1", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "37", sub := "", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "38", sub := "", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "39", sub := "", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "41", sub := "n2", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "41", sub := "n5", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "42", sub := "", ctx := "decreto" }, { act := "RAR 92-A/2009", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "2009-09-28", refs := [] }
] }

/-- DL 265/2009: Decreto-Lei n.º 265/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29. -/
def a246051 : Act := { key := "DL 265/2009", title := "Decreto-Lei n.º 265/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2009-09-29", refs := [] }
] }

/-- DL 266/2009: Decreto-Lei n.º 266/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29. -/
def a246052 : Act := { key := "DL 266/2009", title := "Decreto-Lei n.º 266/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-29", refs := [] }
] }

/-- DL 267/2009: Decreto-Lei n.º 267/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29. -/
def a246053 : Act := { key := "DL 267/2009", title := "Decreto-Lei n.º 267/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2009-09-29", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2009-09-29", refs := [] }
] }

/-- Portaria 1115/2009: Portaria n.º 1115/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29. -/
def a246055 : Act := { key := "Portaria 1115/2009", title := "Portaria n.º 1115/2009 - Diário da República n.º 189/2009, Série I de 2009-09-29.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2009-09-29", refs := [{ act := "Lei 58/2005", art := "2", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2009-09-29", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2009-09-29", refs := [] }
] }

/-- Portaria 1118/2009: Portaria n.º 1118/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30. -/
def a246063 : Act := { key := "Portaria 1118/2009", title := "Portaria n.º 1118/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2009-09-30", refs := [] }
] }

/-- DL 269/2009: Decreto-Lei n.º 269/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30. -/
def a246064 : Act := { key := "DL 269/2009", title := "Decreto-Lei n.º 269/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-30", refs := [{ act := "Lei 12-A/2008", art := "58", sub := "n13", ctx := "" }, { act := "Lei 12-A/2008", art := "63", sub := "n1", ctx := "" }, { act := "Lei 12-A/2008", art := "58", sub := "n2", ctx := "" }, { act := "Lei 12-A/2008", art := "61", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-30", refs := [{ act := "Lei 66-B/2007", art := "42", sub := "n1", ctx := "" }, { act := "Lei 66-B/2007", art := "42", sub := "n4", ctx := "" }, { act := "Lei 66-B/2007", art := "43", sub := "", ctx := "" }, { act := "Lei 66-B/2007", art := "75", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-30", refs := [{ act := "Lei 64-A/2008", art := "21", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-30", refs := [] }
] }

/-- Portaria 1120/2009: Portaria n.º 1120/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30. -/
def a246066 : Act := { key := "Portaria 1120/2009", title := "Portaria n.º 1120/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-30", refs := [] }
] }

/-- Portaria 1121/2009: Portaria n.º 1121/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30. -/
def a246067 : Act := { key := "Portaria 1121/2009", title := "Portaria n.º 1121/2009 - Diário da República n.º 190/2009, Série I de 2009-09-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2009-09-30", refs := [{ act := "DL 343/1999", art := "7", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2009-09-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2009-09-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2009-09-30", refs := [] }
] }

/-- DL 271/2009: Decreto-Lei n.º 271/2009 - Diário da República n.º 191/2009, Série I de 2009-10-01. -/
def a246070 : Act := { key := "DL 271/2009", title := "Decreto-Lei n.º 271/2009 - Diário da República n.º 191/2009, Série I de 2009-10-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "2009-10-01", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "2009-10-01", refs := [] }
] }

end PtLaw.Acts