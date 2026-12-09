import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DRR 33/1988/A: Decreto Regulamentar Regional n.º 33/88/A - Diário da República n.º 178/1988, Série I de 1988-08-03. -/
def a169184 : Act := { key := "DRR 33/1988/A", title := "Decreto Regulamentar Regional n.º 33/88/A - Diário da República n.º 178/1988, Série I de 1988-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-03", refs := [] }
] }

/-- DL 275/1988: Decreto-Lei n.º 275/88 - Diário da República n.º 179/1988, Série I de 1988-08-04. -/
def a169190 : Act := { key := "DL 275/1988", title := "Decreto-Lei n.º 275/88 - Diário da República n.º 179/1988, Série I de 1988-08-04.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1988-08-04", refs := [] }
] }

/-- Lei 88/1988: Lei n.º 88/88 - Diário da República n.º 179/1988, Série I de 1988-08-04. -/
def a169191 : Act := { key := "Lei 88/1988", title := "Lei n.º 88/88 - Diário da República n.º 179/1988, Série I de 1988-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-04", refs := [{ act := "DL 85-C/1975", art := "68", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-04", refs := [] }
] }

/-- RAR 16/1988: Resolução da Assembleia da República n.º 16/88 - Diário da República n.º 179/1988, Série I de 1988-08-04. -/
def a169193 : Act := { key := "RAR 16/1988", title := "Resolução da Assembleia da República n.º 16/88 - Diário da República n.º 179/1988, Série I de 1988-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "15", sub := "", ctx := "decreto" }, { act := "RAR 16/1988", art := "5", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "15", sub := "n3", ctx := "decreto" }, { act := "RAR 16/1988", art := "19", sub := "", ctx := "decreto" }, { act := "RAR 16/1988", art := "9", sub := "n4", ctx := "decreto" }, { act := "RAR 16/1988", art := "16", sub := "n5", ctx := "decreto" }, { act := "RAR 16/1988", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "5", sub := "n2/b", ctx := "decreto" }, { act := "RAR 16/1988", art := "5", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "16", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "5", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "5", sub := "n2/b", ctx := "decreto" }, { act := "RAR 16/1988", art := "18", sub := "n2", ctx := "decreto" }, { act := "RAR 16/1988", art := "18", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "5", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "15", sub := "n2", ctx := "decreto" }, { act := "RAR 16/1988", art := "15", sub := "n1", ctx := "decreto" }, { act := "RAR 16/1988", art := "5", sub := "n2/b", ctx := "decreto" }, { act := "RAR 16/1988", art := "5", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "5", sub := "n2/c", ctx := "decreto" }, { act := "RAR 16/1988", art := "5", sub := "n2/b", ctx := "decreto" }, { act := "RAR 16/1988", art := "5", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "5", sub := "n2/a", ctx := "decreto" }, { act := "RAR 16/1988", art := "18", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1988-08-04", refs := [{ act := "RAR 16/1988", art := "16", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1988-08-04", refs := [] }
] }

/-- Decreto 18/1988: Decreto n.º 18/88 - Diário da República n.º 179/1988, Série I de 1988-08-04. -/
def a169196 : Act := { key := "Decreto 18/1988", title := "Decreto n.º 18/88 - Diário da República n.º 179/1988, Série I de 1988-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-04", refs := [] }
] }

/-- DL 276/1988: Decreto-Lei n.º 276/88 - Diário da República n.º 180/1988, Série I de 1988-08-05. -/
def a169198 : Act := { key := "DL 276/1988", title := "Decreto-Lei n.º 276/88 - Diário da República n.º 180/1988, Série I de 1988-08-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-05", refs := [{ act := "DL 276/1988", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-05", refs := [] }
] }

/-- DL 277/1988: Decreto-Lei n.º 277/88 - Diário da República n.º 180/1988, Série I de 1988-08-05. -/
def a169199 : Act := { key := "DL 277/1988", title := "Decreto-Lei n.º 277/88 - Diário da República n.º 180/1988, Série I de 1988-08-05.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1988-08-05", refs := [] }
] }

/-- DL 278/1988: Decreto-Lei n.º 278/88 - Diário da República n.º 180/1988, Série I de 1988-08-05. -/
def a169200 : Act := { key := "DL 278/1988", title := "Decreto-Lei n.º 278/88 - Diário da República n.º 180/1988, Série I de 1988-08-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-05", refs := [{ act := "DL 328-B/1986", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-05", refs := [{ act := "DL 278/1988", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-05", refs := [{ act := "DL 278/1988", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-05", refs := [{ act := "DL 278/1988", art := "5", sub := "n1", ctx := "decreto" }, { act := "DL 278/1988", art := "1", sub := "", ctx := "decreto" }, { act := "DL 278/1988", art := "3", sub := "", ctx := "decreto" }, { act := "DL 278/1988", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-05", refs := [{ act := "DL 278/1988", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-05", refs := [{ act := "DL 278/1988", art := "9", sub := "", ctx := "decreto" }, { act := "DL 278/1988", art := "5", sub := "", ctx := "decreto" }] }
] }

/-- Lei 89/1988: Lei n.º 89/88 - Diário da República n.º 180/1988, Série I de 1988-08-05. -/
def a169201 : Act := { key := "Lei 89/1988", title := "Lei n.º 89/88 - Diário da República n.º 180/1988, Série I de 1988-08-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-05", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1988-08-05", refs := [{ act := "Lei 89/1988", art := "15", sub := "", ctx := "decreto" }, { act := "Lei 89/1988", art := "24", sub := "n3", ctx := "decreto" }, { act := "Lei 89/1988", art := "13", sub := "", ctx := "decreto" }, { act := "Lei 89/1988", art := "28", sub := "n1/a", ctx := "decreto" }, { act := "Lei 89/1988", art := "31", sub := "", ctx := "decreto" }, { act := "Lei 89/1988", art := "28", sub := "n1/b", ctx := "decreto" }] }
] }

/-- DRR 34/1988/A: Decreto Regulamentar Regional n.º 34/88/A - Diário da República n.º 185/1988, Série I de 1988-08-11. -/
def a169230 : Act := { key := "DRR 34/1988/A", title := "Decreto Regulamentar Regional n.º 34/88/A - Diário da República n.º 185/1988, Série I de 1988-08-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-11", refs := [{ act := "DL 794/1976", art := "11", sub := "", ctx := "" }, { act := "DL 794/1976", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-11", refs := [{ act := "DL 794/1976", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-11", refs := [] }
] }

/-- DL 279/1988: Decreto-Lei n.º 279/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169237 : Act := { key := "DL 279/1988", title := "Decreto-Lei n.º 279/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1988-08-12", refs := [] }
] }

/-- DL 280/1988: Decreto-Lei n.º 280/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169238 : Act := { key := "DL 280/1988", title := "Decreto-Lei n.º 280/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1988-08-12", refs := [] }
] }

/-- DL 281/1988: Decreto-Lei n.º 281/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169239 : Act := { key := "DL 281/1988", title := "Decreto-Lei n.º 281/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-12", refs := [{ act := "DL 281/1988", art := "4", sub := "n2", ctx := "decreto" }, { act := "DL 281/1988", art := "4", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-12", refs := [{ act := "DL 281/1988", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-12", refs := [] }
] }

/-- DL 282/1988: Decreto-Lei n.º 282/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169240 : Act := { key := "DL 282/1988", title := "Decreto-Lei n.º 282/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1988-08-12", refs := [] }
] }

/-- DL 284/1988: Decreto-Lei n.º 284/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169241 : Act := { key := "DL 284/1988", title := "Decreto-Lei n.º 284/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "128", status := .inForce, vigor := "1988-08-12", refs := [] }
] }

/-- DL 285/1988: Decreto-Lei n.º 285/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169242 : Act := { key := "DL 285/1988", title := "Decreto-Lei n.º 285/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "13-A", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-12", refs := [] },
    { ctx := "decreto", label := "17-A", status := .inForce, vigor := "1988-08-12", refs := [{ act := "DL 285/1988", art := "16", sub := "n3/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-12", refs := [] }
] }

/-- DL 286/1988: Decreto-Lei n.º 286/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169243 : Act := { key := "DL 286/1988", title := "Decreto-Lei n.º 286/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1988-08-12", refs := [] }
] }

/-- DL 283/1988: Decreto-Lei n.º 283/88 - Diário da República n.º 186/1988, Série I de 1988-08-12. -/
def a169246 : Act := { key := "DL 283/1988", title := "Decreto-Lei n.º 283/88 - Diário da República n.º 186/1988, Série I de 1988-08-12.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1988-08-12", refs := [] }
] }

/-- DRR 35/1988/A: Decreto Regulamentar Regional n.º 35/88/A - Diário da República n.º 187/1988, Série I de 1988-08-13. -/
def a169250 : Act := { key := "DRR 35/1988/A", title := "Decreto Regulamentar Regional n.º 35/88/A - Diário da República n.º 187/1988, Série I de 1988-08-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-13", refs := [{ act := "DL 794/1976", art := "12", sub := "", ctx := "" }, { act := "DL 794/1976", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-13", refs := [{ act := "DRR 35/1988/A", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-13", refs := [] }
] }

/-- DRR 17/1988/M: Decreto Regulamentar Regional n.º 17/88/M - Diário da República n.º 187/1988, Série I de 1988-08-13. -/
def a169251 : Act := { key := "DRR 17/1988/M", title := "Decreto Regulamentar Regional n.º 17/88/M - Diário da República n.º 187/1988, Série I de 1988-08-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1988-08-13", refs := [] }
] }

/-- Lei 91/1988: Lei n.º 91/88 - Diário da República n.º 187/1988, Série I de 1988-08-13. -/
def a169252 : Act := { key := "Lei 91/1988", title := "Lei n.º 91/88 - Diário da República n.º 187/1988, Série I de 1988-08-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-13", refs := [{ act := "Lei 91/1988", art := "4", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1988-08-13", refs := [{ act := "Lei 91/1988", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1988-08-13", refs := [] }
] }

/-- Lei 92/1988: Lei n.º 92/88 - Diário da República n.º 187/1988, Série I de 1988-08-13. -/
def a169253 : Act := { key := "Lei 92/1988", title := "Lei n.º 92/88 - Diário da República n.º 187/1988, Série I de 1988-08-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-13", refs := [] }
] }

/-- DR 30/1988: Decreto Regulamentar n.º 30/88 - Diário da República n.º 188/1988, Série I de 1988-08-16. -/
def a169263 : Act := { key := "DR 30/1988", title := "Decreto Regulamentar n.º 30/88 - Diário da República n.º 188/1988, Série I de 1988-08-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-16", refs := [{ act := "DR 30/1988", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-16", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-16", refs := [] }
] }

/-- DRR 36/1988/A: Decreto Regulamentar Regional n.º 36/88/A - Diário da República n.º 188/1988, Série I de 1988-08-16. -/
def a169264 : Act := { key := "DRR 36/1988/A", title := "Decreto Regulamentar Regional n.º 36/88/A - Diário da República n.º 188/1988, Série I de 1988-08-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-16", refs := [{ act := "DL 794/1976", art := "11", sub := "", ctx := "" }, { act := "DL 794/1976", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-16", refs := [{ act := "DL 794/1976", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-16", refs := [] }
] }

/-- Lei 93/1988: Lei n.º 93/88 - Diário da República n.º 188/1988, Série I de 1988-08-16. -/
def a169267 : Act := { key := "Lei 93/1988", title := "Lei n.º 93/88 - Diário da República n.º 188/1988, Série I de 1988-08-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-16", refs := [{ act := "Lei 93/1988", art := "92", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-16", refs := [] }
] }

/-- Lei 94/1988: Lei n.º 94/88 - Diário da República n.º 189/1988, Série I de 1988-08-17. -/
def a169290 : Act := { key := "Lei 94/1988", title := "Lei n.º 94/88 - Diário da República n.º 189/1988, Série I de 1988-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-17", refs := [] }
] }

/-- Lei 96/1988: Lei n.º 96/88 - Diário da República n.º 189/1988, Série I de 1988-08-17. -/
def a169291 : Act := { key := "Lei 96/1988", title := "Lei n.º 96/88 - Diário da República n.º 189/1988, Série I de 1988-08-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-17", refs := [] }
] }

/-- Lei 98/1988: Lei n.º 98/88 - Diário da República n.º 189/1988, Série I de 1988-08-17. -/
def a169292 : Act := { key := "Lei 98/1988", title := "Lei n.º 98/88 - Diário da República n.º 189/1988, Série I de 1988-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-17", refs := [] }
] }

/-- Portaria 558/1988: Portaria n.º 558/88 - Diário da República n.º 189/1988, Série I de 1988-08-17. -/
def a169301 : Act := { key := "Portaria 558/1988", title := "Portaria n.º 558/88 - Diário da República n.º 189/1988, Série I de 1988-08-17.", articles := [
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1988-08-17", refs := [{ act := "Portaria 558/1988", art := "54", sub := "", ctx := "decreto" }] }
] }

/-- DL 287/1988: Decreto-Lei n.º 287/88 - Diário da República n.º 191/1988, Série I de 1988-08-19. -/
def a169319 : Act := { key := "DL 287/1988", title := "Decreto-Lei n.º 287/88 - Diário da República n.º 191/1988, Série I de 1988-08-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 18/1988", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 18/1988", art := "2", sub := "n1", ctx := "" }, { act := "DL 18/1988", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 287/1988", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 287/1988", art := "6", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "16", sub := "", ctx := "decreto" }, { act := "DL 287/1988", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "11", sub := "", ctx := "decreto" }, { act := "DL 287/1988", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "19", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 381-D/1985", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "26", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "40", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "2", sub := "", ctx := "decreto" }, { act := "DL 18/1988", art := "8", sub := "", ctx := "" }, { act := "DL 287/1988", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "14", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "44", sub := "n1", ctx := "decreto" }, { act := "DL 287/1988", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "6", sub := "", ctx := "" }, { act := "DL 400/1987", art := "1", sub := "n2", ctx := "" }, { act := "DL 400/1987", art := "2", sub := "", ctx := "" }, { act := "DL 400/1987", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1988-08-19", refs := [{ act := "DL 287/1988", art := "2", sub := "", ctx := "" }, { act := "DL 287/1988", art := "19", sub := "n4", ctx := "" }, { act := "DL 18/1988", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1988-08-19", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1988-08-19", refs := [] }
] }

/-- DL 288/1988: Decreto-Lei n.º 288/88 - Diário da República n.º 194/1988, Série I de 1988-08-23. -/
def a169348 : Act := { key := "DL 288/1988", title := "Decreto-Lei n.º 288/88 - Diário da República n.º 194/1988, Série I de 1988-08-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-23", refs := [] }
] }

/-- DR 31/1988: Decreto Regulamentar n.º 31/88 - Diário da República n.º 194/1988, Série I de 1988-08-23. -/
def a169349 : Act := { key := "DR 31/1988", title := "Decreto Regulamentar n.º 31/88 - Diário da República n.º 194/1988, Série I de 1988-08-23.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-23", refs := [] }
] }

/-- Lei 99/1988: Lei n.º 99/88 - Diário da República n.º 194/1988, Série I de 1988-08-23. -/
def a169350 : Act := { key := "Lei 99/1988", title := "Lei n.º 99/88 - Diário da República n.º 194/1988, Série I de 1988-08-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-23", refs := [] }
] }

/-- DL 290/1988: Decreto-Lei n.º 290/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169366 : Act := { key := "DL 290/1988", title := "Decreto-Lei n.º 290/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-24", refs := [{ act := "DL 290/1988", art := "9", sub := "n1/c", ctx := "decreto" }, { act := "DL 290/1988", art := "9", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-24", refs := [{ act := "DL 290/1988", art := "9", sub := "n1/c", ctx := "decreto" }, { act := "DL 290/1988", art := "9", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-24", refs := [{ act := "DL 102/2008", art := "9", sub := "n1/a", ctx := "" }, { act := "DL 102/2008", art := "30", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-24", refs := [] }
] }

/-- DL 291/1988: Decreto-Lei n.º 291/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169367 : Act := { key := "DL 291/1988", title := "Decreto-Lei n.º 291/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "261-A", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-24", refs := [] }
] }

/-- DL 292/1988: Decreto-Lei n.º 292/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169368 : Act := { key := "DL 292/1988", title := "Decreto-Lei n.º 292/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1988-08-24", refs := [] }
] }

/-- DL 293/1988: Decreto-Lei n.º 293/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169369 : Act := { key := "DL 293/1988", title := "Decreto-Lei n.º 293/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-24", refs := [{ act := "DL 293/1988", art := "4", sub := "", ctx := "decreto" }, { act := "DL 293/1988", art := "5", sub := "", ctx := "decreto" }] }
] }

/-- DL 294/1988: Decreto-Lei n.º 294/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169370 : Act := { key := "DL 294/1988", title := "Decreto-Lei n.º 294/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1988-08-24", refs := [] }
] }

/-- DL 295/1988: Decreto-Lei n.º 295/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169371 : Act := { key := "DL 295/1988", title := "Decreto-Lei n.º 295/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "77", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "78", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "81", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "82", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "85", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "88", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "93", status := .revoked, vigor := "1988-08-24", refs := [] }
] }

/-- DL 296/1988: Decreto-Lei n.º 296/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169372 : Act := { key := "DL 296/1988", title := "Decreto-Lei n.º 296/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-24", refs := [] }
] }

/-- DL 297/1988: Decreto-Lei n.º 297/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169373 : Act := { key := "DL 297/1988", title := "Decreto-Lei n.º 297/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "4-A", status := .revoked, vigor := "1988-08-24", refs := [] }
] }

/-- DL 298/1988: Decreto-Lei n.º 298/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169374 : Act := { key := "DL 298/1988", title := "Decreto-Lei n.º 298/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-24", refs := [{ act := "DL 85/1987", art := "1", sub := "b", ctx := "" }] }
] }

/-- DRR 37/1988/A: Decreto Regulamentar Regional n.º 37/88/A - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169375 : Act := { key := "DRR 37/1988/A", title := "Decreto Regulamentar Regional n.º 37/88/A - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1988-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-24", refs := [] }
] }

/-- DL 299/1988: Decreto-Lei n.º 299/88 - Diário da República n.º 195/1988, Série I de 1988-08-24. -/
def a169376 : Act := { key := "DL 299/1988", title := "Decreto-Lei n.º 299/88 - Diário da República n.º 195/1988, Série I de 1988-08-24.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1988-08-24", refs := [] }
] }

/-- Lei 100/1988: Lei n.º 100/88 - Diário da República n.º 196/1988, Série I de 1988-08-25. -/
def a169377 : Act := { key := "Lei 100/1988", title := "Lei n.º 100/88 - Diário da República n.º 196/1988, Série I de 1988-08-25.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-25", refs := [] }
] }

/-- Lei 101/1988: Lei n.º 101/88 - Diário da República n.º 196/1988, Série I de 1988-08-25. -/
def a169378 : Act := { key := "Lei 101/1988", title := "Lei n.º 101/88 - Diário da República n.º 196/1988, Série I de 1988-08-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-25", refs := [{ act := "Lei 30/1987", art := "34", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1988-08-25", refs := [{ act := "DL 91/1987", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-25", refs := [] }
] }

/-- Lei 102/1988: Lei n.º 102/88 - Diário da República n.º 196/1988, Série I de 1988-08-25. -/
def a169379 : Act := { key := "Lei 102/1988", title := "Lei n.º 102/88 - Diário da República n.º 196/1988, Série I de 1988-08-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-25", refs := [{ act := "Lei 102/1988", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-25", refs := [{ act := "Lei 102/1988", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-25", refs := [{ act := "DL 464/1982", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-25", refs := [] }
] }

/-- DL 300/1988: Decreto-Lei n.º 300/88 - Diário da República n.º 197/1988, Série I de 1988-08-26. -/
def a169388 : Act := { key := "DL 300/1988", title := "Decreto-Lei n.º 300/88 - Diário da República n.º 197/1988, Série I de 1988-08-26.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-26", refs := [] }
] }

/-- Decreto 19/1988: Decreto n.º 19/88 - Diário da República n.º 197/1988, Série I de 1988-08-26. -/
def a169389 : Act := { key := "Decreto 19/1988", title := "Decreto n.º 19/88 - Diário da República n.º 197/1988, Série I de 1988-08-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-26", refs := [{ act := "Decreto 19/1988", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-26", refs := [{ act := "Decreto 19/1988", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-26", refs := [{ act := "Decreto 19/1988", art := "9", sub := "n1", ctx := "decreto" }, { act := "Decreto 19/1988", art := "10", sub := "n1", ctx := "decreto" }, { act := "Decreto 19/1988", art := "2", sub := "n2", ctx := "decreto" }, { act := "Decreto 19/1988", art := "8", sub := "", ctx := "decreto" }] }
] }

/-- DL 301/1988: Decreto-Lei n.º 301/88 - Diário da República n.º 198/1988, Série I de 1988-08-27. -/
def a169396 : Act := { key := "DL 301/1988", title := "Decreto-Lei n.º 301/88 - Diário da República n.º 198/1988, Série I de 1988-08-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-27", refs := [{ act := "DL 301/1988", art := "1", sub := "", ctx := "decreto" }, { act := "DL 301/1988", art := "2", sub := "", ctx := "decreto" }, { act := "DL 301/1988", art := "3", sub := "", ctx := "decreto" }, { act := "DL 301/1988", art := "4", sub := "", ctx := "decreto" }, { act := "DL 301/1988", art := "5", sub := "", ctx := "decreto" }, { act := "DL 301/1988", art := "6", sub := "", ctx := "decreto" }, { act := "DL 301/1988", art := "7", sub := "", ctx := "decreto" }, { act := "DL 301/1988", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "19-A", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1988-08-27", refs := [] }
] }

/-- Lei 103/1988: Lei n.º 103/88 - Diário da República n.º 198/1988, Série I de 1988-08-27. -/
def a169397 : Act := { key := "Lei 103/1988", title := "Lei n.º 103/88 - Diário da República n.º 198/1988, Série I de 1988-08-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-27", refs := [] }
] }

/-- Decreto 20/1988: Decreto n.º 20/88 - Diário da República n.º 200/1988, Série I de 1988-08-30. -/
def a169412 : Act := { key := "Decreto 20/1988", title := "Decreto n.º 20/88 - Diário da República n.º 200/1988, Série I de 1988-08-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "12", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1988-08-30", refs := [{ act := "Decreto 20/1988", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 20/1988", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1988-08-30", refs := [] }
] }

/-- DRR 18/1988/M: Decreto Regulamentar Regional n.º 18/88/M - Diário da República n.º 200/1988, Série I de 1988-08-30. -/
def a169414 : Act := { key := "DRR 18/1988/M", title := "Decreto Regulamentar Regional n.º 18/88/M - Diário da República n.º 200/1988, Série I de 1988-08-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-30", refs := [{ act := "DLR 2/1988/M", art := "8", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-30", refs := [{ act := "DL 211/1979", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-30", refs := [] }
] }

/-- Decreto 21/1988: Decreto n.º 21/88 - Diário da República n.º 201/1988, Série I de 1988-08-31. -/
def a169419 : Act := { key := "Decreto 21/1988", title := "Decreto n.º 21/88 - Diário da República n.º 201/1988, Série I de 1988-08-31.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-31", refs := [{ act := "Decreto 21/1988", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1988-08-31", refs := [{ act := "Decreto 21/1988", art := "15", sub := "", ctx := "decreto" }, { act := "Decreto 21/1988", art := "16", sub := "", ctx := "decreto" }, { act := "Decreto 21/1988", art := "17", sub := "", ctx := "decreto" }, { act := "Decreto 21/1988", art := "18", sub := "", ctx := "decreto" }, { act := "Decreto 21/1988", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto 21/1988", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1988-08-31", refs := [] }
] }

/-- Decreto 22/1988: Decreto n.º 22/88 - Diário da República n.º 201/1988, Série I de 1988-08-31. -/
def a169420 : Act := { key := "Decreto 22/1988", title := "Decreto n.º 22/88 - Diário da República n.º 201/1988, Série I de 1988-08-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-31", refs := [] }
] }

/-- Lei 105/1988: Lei n.º 105/88 - Diário da República n.º 201/1988, Série I de 1988-08-31. -/
def a169422 : Act := { key := "Lei 105/1988", title := "Lei n.º 105/88 - Diário da República n.º 201/1988, Série I de 1988-08-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-31", refs := [] }
] }

/-- Lei 104/1988: Lei n.º 104/88 - Diário da República n.º 201/1988, Série I de 1988-08-31. -/
def a169427 : Act := { key := "Lei 104/1988", title := "Lei n.º 104/88 - Diário da República n.º 201/1988, Série I de 1988-08-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-08-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-08-31", refs := [] }
] }

/-- Decreto 24/1988: Decreto n.º 24/88 - Diário da República n.º 202/1988, Série I de 1988-09-01. -/
def a169448 : Act := { key := "Decreto 24/1988", title := "Decreto n.º 24/88 - Diário da República n.º 202/1988, Série I de 1988-09-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-09-01", refs := [] }
] }

/-- Decreto 23/1988: Decreto n.º 23/88 - Diário da República n.º 202/1988, Série I de 1988-09-01. -/
def a169449 : Act := { key := "Decreto 23/1988", title := "Decreto n.º 23/88 - Diário da República n.º 202/1988, Série I de 1988-09-01.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1988-09-01", refs := [{ act := "Decreto 23/1988", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1988-09-01", refs := [{ act := "Decreto 23/1988", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1988-09-01", refs := [{ act := "Decreto 23/1988", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1988-09-01", refs := [{ act := "Decreto 23/1988", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1988-09-01", refs := [{ act := "Decreto 23/1988", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1988-09-01", refs := [{ act := "Decreto 23/1988", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1988-09-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1988-09-01", refs := [{ act := "Decreto 23/1988", art := "13", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "14", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "17", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 23/1988", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1988-09-01", refs := [] }
] }

/-- DL 302/1988: Decreto-Lei n.º 302/88 - Diário da República n.º 203/1988, Série I de 1988-09-02. -/
def a169457 : Act := { key := "DL 302/1988", title := "Decreto-Lei n.º 302/88 - Diário da República n.º 203/1988, Série I de 1988-09-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "1988-09-02", refs := [] },
    { ctx := "anexo", label := "27", status := .revoked, vigor := "1988-09-02", refs := [] }
] }

end PtLaw.Acts