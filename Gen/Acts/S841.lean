import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 370/2012: Portaria n.º 370/2012 - Diário da República n.º 217/2012, Série I de 2012-11-09. -/
def a253465 : Act := { key := "Portaria 370/2012", title := "Portaria n.º 370/2012 - Diário da República n.º 217/2012, Série I de 2012-11-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-09", refs := [] }
] }

/-- DL 244/2012: Decreto-Lei n.º 244/2012 - Diário da República n.º 217/2012, Série I de 2012-11-09. -/
def a253466 : Act := { key := "DL 244/2012", title := "Decreto-Lei n.º 244/2012 - Diário da República n.º 217/2012, Série I de 2012-11-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 244/2012", art := "1", sub := "n1", ctx := "anexo" }, { act := "DL 244/2012", art := "1", sub := "n2/a", ctx := "anexo" }, { act := "DL 244/2012", art := "1", sub := "n2/b", ctx := "anexo" }, { act := "DL 244/2012", art := "1", sub := "n2/c", ctx := "anexo" }, { act := "DL 244/2012", art := "1", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "6-A", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "12-A", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 244/2012", art := "15", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 244/2012", art := "1", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 244/2012", art := "15", sub := "n1", ctx := "anexo" }, { act := "DL 244/2012", art := "17", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 244/2012", art := "1", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 244/2012", art := "1", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "1", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "2", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "3", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "4", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "5", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "6", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "7", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "8", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "9", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "10", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "11", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "12", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 244/2012", art := "7", sub := "n3", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "13", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "14", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "15", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "16", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "17", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DL 262/1986", art := "414-A", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "17-A", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "18", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "19", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "20", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "21", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "22", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "23", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "24", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo3", label := "25", status := .inForce, vigor := "2012-11-09", refs := [] }
] }

/-- DL 245/2012: Decreto-Lei n.º 245/2012 - Diário da República n.º 217/2012, Série I de 2012-11-09. -/
def a253467 : Act := { key := "DL 245/2012", title := "Decreto-Lei n.º 245/2012 - Diário da República n.º 217/2012, Série I de 2012-11-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-09", refs := [] }
] }

/-- DRR 21/2012/A: Decreto Regulamentar Regional n.º 21/2012/A - Diário da República n.º 217/2012, Série I de 2012-11-09. -/
def a253468 : Act := { key := "DRR 21/2012/A", title := "Decreto Regulamentar Regional n.º 21/2012/A - Diário da República n.º 217/2012, Série I de 2012-11-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-09", refs := [{ act := "DRR 21/2012/A", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-09", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-09", refs := [] }
] }

/-- Decreto lei 246/201: DECRETO LEI n.º 246/201 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 219, de 13.11.2012, Pág. 6540 -/
def a253471 : Act := { key := "Decreto lei 246/201", title := "DECRETO LEI n.º 246/201 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 219, de 13.11.2012, Pág. 6540", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-13", refs := [] }
] }

/-- DRR 22/2012/A: Decreto Regulamentar Regional n.º 22/2012/A - Diário da República n.º 219/2012, Série I de 2012-11-13. -/
def a253473 : Act := { key := "DRR 22/2012/A", title := "Decreto Regulamentar Regional n.º 22/2012/A - Diário da República n.º 219/2012, Série I de 2012-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "27", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "28", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "29", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "30", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "31", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "32", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "33", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "34", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "35", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "36", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "37", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "38", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "39", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "40", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "41", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "42", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "43", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "44", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "45", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "46", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "47", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "48", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "49", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "50", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "51", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "52", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "53", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "54", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "55", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "56", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "57", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "58", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "59", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "60", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "61", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "62", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "63", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "64", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "65", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "66", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "67", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "68", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "69", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "70", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "71", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "72", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "73", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "74", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "75", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "76", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "77", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "78", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "79", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "80", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "81", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "82", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "83", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "84", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "85", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "86", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "87", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "88", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "89", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "90", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "91", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "92", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "93", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "94", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "95", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "96", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "97", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "98", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "99", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "100", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "101", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "102", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "103", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "104", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "105", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "106", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "107", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "108", status := .revoked, vigor := "2012-11-13", refs := [] },
    { ctx := "anexo", label := "109", status := .revoked, vigor := "2012-11-13", refs := [] }
] }

/-- DL 246/2012: Decreto-Lei n.º 246/2012 - Diário da República n.º 219/2012, Série I de 2012-11-13. -/
def a253490 : Act := { key := "DL 246/2012", title := "Decreto-Lei n.º 246/2012 - Diário da República n.º 219/2012, Série I de 2012-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-13", refs := [] }
] }

/-- RAR 137/2012: Resolução da Assembleia da República n.º 137/2012 - Diário da República n.º 220/2012, Série I de 2012-11-14. -/
def a253492 : Act := { key := "RAR 137/2012", title := "Resolução da Assembleia da República n.º 137/2012 - Diário da República n.º 220/2012, Série I de 2012-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "1", sub := "n2", ctx := "decreto" }, { act := "RAR 137/2012", art := "3", sub := "n7", ctx := "decreto" }, { act := "RAR 137/2012", art := "6", sub := "n2", ctx := "decreto" }, { act := "RAR 137/2012", art := "6", sub := "n3", ctx := "decreto" }, { act := "RAR 137/2012", art := "6", sub := "n6", ctx := "decreto" }, { act := "RAR 137/2012", art := "6", sub := "n7", ctx := "decreto" }, { act := "RAR 137/2012", art := "6", sub := "n8", ctx := "decreto" }, { act := "RAR 137/2012", art := "17", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "29", sub := "n1", ctx := "decreto" }, { act := "RAR 137/2012", art := "30", sub := "n5", ctx := "decreto" }, { act := "RAR 137/2012", art := "31", sub := "n5", ctx := "decreto" }, { act := "RAR 137/2012", art := "35", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "38", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "39", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "41", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "42", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "43", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "44", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "49", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "50", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "51", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "1", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "3", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "9", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "48", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "4", sub := "n1", ctx := "decreto" }, { act := "RAR 137/2012", art := "9", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "225", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "235", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "17", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "19", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "301", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "305", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "9", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "30", sub := "", ctx := "decreto" }, { act := "RAR 137/2012", art := "44", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "297", sub := "n1", ctx := "decreto" }, { act := "RAR 137/2012", art := "297", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RAR 137/2012", art := "26", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "39", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "44", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "49", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "47", sub := "n4", ctx := "anexo2" }, { act := "RAR 137/2012", art := "49", sub := "a", ctx := "anexo2" }, { act := "RAR 137/2012", art := "51", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "54", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "58", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "62", sub := "n3", ctx := "anexo2" }, { act := "RAR 137/2012", art := "67", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "69", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "71", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "72", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "75", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "76", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "82", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "91", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "136", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "5", sub := "n2", ctx := "anexo2" }, { act := "RAR 137/2012", art := "6", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "5", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "1", sub := "", ctx := "anexo2" }, { act := "RAR 137/2012", art := "4", sub := "b", ctx := "anexo2" }, { act := "RAR 137/2012", art := "9", sub := "c", ctx := "anexo2" }] },
    { ctx := "anexo8", label := "121-A", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo12", label := "1", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo12", label := "2", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo12", label := "3", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo12", label := "4", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo12", label := "5", status := .inForce, vigor := "2012-11-14", refs := [] }
] }

/-- DRR 23/2012/A: Decreto Regulamentar Regional n.º 23/2012/A - Diário da República n.º 220/2012, Série I de 2012-11-14. -/
def a253493 : Act := { key := "DRR 23/2012/A", title := "Decreto Regulamentar Regional n.º 23/2012/A - Diário da República n.º 220/2012, Série I de 2012-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-14", refs := [] }
] }

/-- RCM 94-A/2012: Resolução do Conselho de Ministros n.º 94-A/2012 - Diário da República n.º 220/2012, 1º Suplemento, Série I de 2012-11-14. -/
def a253494 : Act := { key := "RCM 94-A/2012", title := "Resolução do Conselho de Ministros n.º 94-A/2012 - Diário da República n.º 220/2012, 1º Suplemento, Série I de 2012-11-14.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-14", refs := [{ act := "DL 232/2012", art := "4", sub := "n2", ctx := "" }, { act := "DL 232/2012", art := "4", sub := "n3", ctx := "" }, { act := "RCM 94-A/2012", art := "14", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-14", refs := [{ act := "DL 486/1999", art := "21", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "1", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-14", refs := [{ act := "DL 232/2012", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "9", sub := "", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "6", sub := "n2", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "2", sub := "n3", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "3", sub := "n10", ctx := "anexo" }, { act := "DL 262/1986", art := "483", sub := "", ctx := "" }, { act := "DL 262/1986", art := "485", sub := "", ctx := "" }, { act := "RCM 94-A/2012", art := "18", sub := "", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "3", sub := "n3/a", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "7", sub := "n2/d", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "3", sub := "n10", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "7", sub := "n2/a", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "7", sub := "n2/b", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "7", sub := "n2/d", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "8", sub := "n2/d", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "2", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "2", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "6", sub := "", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "5", sub := "", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "27", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "10", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2012-11-14", refs := [{ act := "DL 232/2012", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "14", sub := "n1", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "14", sub := "n3", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "14", sub := "n4", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "16", sub := "n1", ctx := "anexo" }, { act := "RCM 94-A/2012", art := "17", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2012-11-14", refs := [{ act := "RCM 94-A/2012", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2012-11-14", refs := [] },
    { ctx := "anexo2", label := "único", status := .inForce, vigor := "2012-11-14", refs := [{ act := "DL 232/2012", art := "5", sub := "", ctx := "" }, { act := "DL 232/2012", art := "4", sub := "n4/e", ctx := "" }] }
] }

/-- DLR 31/2012/M: Decreto Legislativo Regional n.º 31/2012/M - Diário da República n.º 221/2012, Série I de 2012-11-15. -/
def a253498 : Act := { key := "DLR 31/2012/M", title := "Decreto Legislativo Regional n.º 31/2012/M - Diário da República n.º 221/2012, Série I de 2012-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-15", refs := [] }
] }

/-- Portaria 370-A/2012: Portaria n.º 370-A/2012 - Diário da República n.º 221/2012, 1º Suplemento, Série I de 2012-11-15. -/
def a253505 : Act := { key := "Portaria 370-A/2012", title := "Portaria n.º 370-A/2012 - Diário da República n.º 221/2012, 1º Suplemento, Série I de 2012-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-15", refs := [{ act := "Portaria 370-A/2012", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-15", refs := [{ act := "Portaria 370-A/2012", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-15", refs := [] }
] }

/-- Portaria 371/2012: Portaria n.º 371/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253507 : Act := { key := "Portaria 371/2012", title := "Portaria n.º 371/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- Decreto 27/2012: Decreto n.º 27/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253508 : Act := { key := "Decreto 27/2012", title := "Decreto n.º 27/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-16", refs := [{ act := "Decreto 27/2012", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- Portaria 372/2012: Portaria n.º 372/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253509 : Act := { key := "Portaria 372/2012", title := "Portaria n.º 372/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-16", refs := [{ act := "Lei 1/2005", art := "5", sub := "n7", ctx := "" }, { act := "Lei 1/2005", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- Portaria 373/2012: Portaria n.º 373/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253510 : Act := { key := "Portaria 373/2012", title := "Portaria n.º 373/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-16", refs := [{ act := "Lei 1/2005", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-16", refs := [{ act := "Lei 1/2005", art := "4", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- Portaria 374/2012: Portaria n.º 374/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253511 : Act := { key := "Portaria 374/2012", title := "Portaria n.º 374/2012 - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-16", refs := [{ act := "Portaria 374/2012", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-16", refs := [{ act := "Lei 1/2005", art := "4", sub := "n2", ctx := "" }, { act := "Lei 1/2005", art := "5", sub := "n7", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- DLR 32/2012/M: Decreto Legislativo Regional n.º 32/2012/M - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253512 : Act := { key := "DLR 32/2012/M", title := "Decreto Legislativo Regional n.º 32/2012/M - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- DLR 33/2012/M: Decreto Legislativo Regional n.º 33/2012/M - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253513 : Act := { key := "DLR 33/2012/M", title := "Decreto Legislativo Regional n.º 33/2012/M - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-16", refs := [{ act := "DLR 33/2012/M", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-16", refs := [{ act := "DLR 33/2012/M", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2012-11-16", refs := [{ act := "DLR 27/2004/M", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2012-11-16", refs := [{ act := "DLR 33/2012/M", art := "3", sub := "n2", ctx := "decreto" }, { act := "DLR 33/2012/M", art := "5", sub := "", ctx := "decreto" }, { act := "DLR 33/2012/M", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- DRR 34/2012/M: Decreto Regulamentar Regional n.º 34/2012/M - Diário da República n.º 222/2012, Série I de 2012-11-16. -/
def a253514 : Act := { key := "DRR 34/2012/M", title := "Decreto Regulamentar Regional n.º 34/2012/M - Diário da República n.º 222/2012, Série I de 2012-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-16", refs := [{ act := "DRR 8/2011/M", art := "2", sub := "n1/m", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-16", refs := [{ act := "DL 4/2015", art := "41", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-16", refs := [{ act := "Lei 2/2004", art := "25", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-16", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2012-11-16", refs := [] }
] }

/-- Portaria 375/2012: Portaria n.º 375/2012 - Diário da República n.º 223/2012, Série I de 2012-11-19. -/
def a253522 : Act := { key := "Portaria 375/2012", title := "Portaria n.º 375/2012 - Diário da República n.º 223/2012, Série I de 2012-11-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-19", refs := [{ act := "DR 17/1998", art := "20", sub := "a", ctx := "" }, { act := "DR 17/1998", art := "20", sub := "c", ctx := "" }, { act := "DR 17/1998", art := "20", sub := "d", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-19", refs := [] }
] }

/-- Portaria 376/2012: Portaria n.º 376/2012 - Diário da República n.º 223/2012, Série I de 2012-11-19. -/
def a253523 : Act := { key := "Portaria 376/2012", title := "Portaria n.º 376/2012 - Diário da República n.º 223/2012, Série I de 2012-11-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-19", refs := [] }
] }

/-- DL 247/2012: Decreto-Lei n.º 247/2012 - Diário da República n.º 223/2012, Série I de 2012-11-19. -/
def a253524 : Act := { key := "DL 247/2012", title := "Decreto-Lei n.º 247/2012 - Diário da República n.º 223/2012, Série I de 2012-11-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-19", refs := [{ act := "Lei 12-A/2008", art := "95", sub := "", ctx := "" }, { act := "Lei 12-A/2008", art := "96", sub := "", ctx := "" }, { act := "Lei 12-A/2008", art := "97", sub := "", ctx := "" }, { act := "Lei 12-A/2008", art := "100", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-19", refs := [] }
] }

/-- DLR 35/2012/M: Decreto Legislativo Regional n.º 35/2012/M - Diário da República n.º 223/2012, Série I de 2012-11-19. -/
def a253525 : Act := { key := "DLR 35/2012/M", title := "Decreto Legislativo Regional n.º 35/2012/M - Diário da República n.º 223/2012, Série I de 2012-11-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-19", refs := [] }
] }

/-- DLR 36/2012/M: Decreto Legislativo Regional n.º 36/2012/M - Diário da República n.º 223/2012, Série I de 2012-11-19. -/
def a253526 : Act := { key := "DLR 36/2012/M", title := "Decreto Legislativo Regional n.º 36/2012/M - Diário da República n.º 223/2012, Série I de 2012-11-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-19", refs := [] }
] }

/-- Decreto 28/2012: Decreto n.º 28/2012 - Diário da República n.º 224/2012, Série I de 2012-11-20. -/
def a253534 : Act := { key := "Decreto 28/2012", title := "Decreto n.º 28/2012 - Diário da República n.º 224/2012, Série I de 2012-11-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2012-11-20", refs := [] }
] }

/-- Portaria 377/2012: Portaria n.º 377/2012 - Diário da República n.º 224/2012, Série I de 2012-11-20. -/
def a253535 : Act := { key := "Portaria 377/2012", title := "Portaria n.º 377/2012 - Diário da República n.º 224/2012, Série I de 2012-11-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-20", refs := [] }
] }

/-- Portaria 378/2012: Portaria n.º 378/2012 - Diário da República n.º 224/2012, Série I de 2012-11-20. -/
def a253536 : Act := { key := "Portaria 378/2012", title := "Portaria n.º 378/2012 - Diário da República n.º 224/2012, Série I de 2012-11-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-20", refs := [{ act := "Portaria 378/2012", art := "1", sub := "", ctx := "decreto" }, { act := "Portaria 378/2012", art := "2", sub := "", ctx := "decreto" }, { act := "Portaria 378/2012", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-20", refs := [] }
] }

/-- Decreto 29/2012: Decreto n.º 29/2012 - Diário da República n.º 225/2012, Série I de 2012-11-21. -/
def a253539 : Act := { key := "Decreto 29/2012", title := "Decreto n.º 29/2012 - Diário da República n.º 225/2012, Série I de 2012-11-21.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2012-11-21", refs := [] }
] }

/-- DL 248/2012: Decreto-Lei n.º 248/2012 - Diário da República n.º 225/2012, Série I de 2012-11-21. -/
def a253541 : Act := { key := "DL 248/2012", title := "Decreto-Lei n.º 248/2012 - Diário da República n.º 225/2012, Série I de 2012-11-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 248/2012", art := "3", sub := "", ctx := "anexo" }, { act := "DL 248/2012", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 248/2012", art := "17", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 248/2012", art := "3", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "18-A", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 248/2012", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "19-A", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 248/2012", art := "28", sub := "", ctx := "anexo" }] }
] }

/-- DL 249/2012: Decreto-Lei n.º 249/2012 - Diário da República n.º 225/2012, Série I de 2012-11-21. -/
def a253542 : Act := { key := "DL 249/2012", title := "Decreto-Lei n.º 249/2012 - Diário da República n.º 225/2012, Série I de 2012-11-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "1-A", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 249/2012", art := "18", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 249/2012", art := "13", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 40/1989", art := "39", sub := "", ctx := "" }, { act := "DL 40/1989", art := "40", sub := "", ctx := "" }, { act := "DL 40/1989", art := "36", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 249/2012", art := "5", sub := "n1/g", ctx := "" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 113/2011", art := "4", sub := "g", ctx := "" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 249/2012", art := "33", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "35-A", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "35-B", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 249/2012", art := "32", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 249/2012", art := "5", sub := "n1/b", ctx := "" }, { act := "DL 249/2012", art := "5", sub := "n1/f", ctx := "" }, { act := "DL 249/2012", art := "19", sub := "", ctx := "" }, { act := "DL 249/2012", art := "20", sub := "", ctx := "" }, { act := "DL 249/2012", art := "22", sub := "", ctx := "" }, { act := "DL 249/2012", art := "23", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "48-A", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2012-11-21", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2012-11-21", refs := [{ act := "DL 249/2012", art := "49", sub := "", ctx := "anexo" }] }
] }

/-- Portaria 380/2012: Portaria n.º 380/2012 - Diário da República n.º 226/2012, Série I de 2012-11-22. -/
def a253547 : Act := { key := "Portaria 380/2012", title := "Portaria n.º 380/2012 - Diário da República n.º 226/2012, Série I de 2012-11-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-22", refs := [] }
] }

/-- Portaria 381/2012: Portaria n.º 381/2012 - Diário da República n.º 226/2012, Série I de 2012-11-22. -/
def a253548 : Act := { key := "Portaria 381/2012", title := "Portaria n.º 381/2012 - Diário da República n.º 226/2012, Série I de 2012-11-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-22", refs := [{ act := "Portaria 381/2012", art := "5", sub := "", ctx := "decreto" }, { act := "Portaria 381/2012", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-22", refs := [{ act := "Portaria 381/2012", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-22", refs := [{ act := "Portaria 381/2012", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2012-11-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2012-11-22", refs := [] }
] }

/-- Portaria 382/2012: Portaria n.º 382/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23. -/
def a253554 : Act := { key := "Portaria 382/2012", title := "Portaria n.º 382/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2012-11-23", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2012-11-23", refs := [] }
] }

/-- Portaria 383/2012: Portaria n.º 383/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23. -/
def a253555 : Act := { key := "Portaria 383/2012", title := "Portaria n.º 383/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-23", refs := [{ act := "DL 97/2002", art := "50", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-23", refs := [{ act := "DL 30/2004", art := "1", sub := "n2", ctx := "" }, { act := "DL 30/2004", art := "2", sub := "", ctx := "" }] }
] }

/-- DL 250/2012: Decreto-Lei n.º 250/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23. -/
def a253556 : Act := { key := "DL 250/2012", title := "Decreto-Lei n.º 250/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-23", refs := [{ act := "DL 403/1986", art := "17", sub := "", ctx := "" }, { act := "DL 403/1986", art := "48", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-23", refs := [] }
] }

/-- DL 251/2012: Decreto-Lei n.º 251/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23. -/
def a253557 : Act := { key := "DL 251/2012", title := "Decreto-Lei n.º 251/2012 - Diário da República n.º 227/2012, Série I de 2012-11-23.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2012-11-23", refs := [{ act := "Lei 62/2007", art := "49", sub := "n1/b", ctx := "" }, { act := "Lei 62/2007", art := "49", sub := "n1/c", ctx := "" }] }
] }

/-- Portaria 384/2012: Portaria n.º 384/2012 - Diário da República n.º 228/2012, Série I de 2012-11-26. -/
def a253565 : Act := { key := "Portaria 384/2012", title := "Portaria n.º 384/2012 - Diário da República n.º 228/2012, Série I de 2012-11-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-26", refs := [] }
] }

/-- DL 252/2012: Decreto-Lei n.º 252/2012 - Diário da República n.º 228/2012, Série I de 2012-11-26. -/
def a253566 : Act := { key := "DL 252/2012", title := "Decreto-Lei n.º 252/2012 - Diário da República n.º 228/2012, Série I de 2012-11-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-26", refs := [] }
] }

/-- DL 253/2012: Decreto-Lei n.º 253/2012 - Diário da República n.º 229/2012, Série I de 2012-11-27. -/
def a253572 : Act := { key := "DL 253/2012", title := "Decreto-Lei n.º 253/2012 - Diário da República n.º 229/2012, Série I de 2012-11-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2012-11-27", refs := [{ act := "DL 253/2012", art := "21", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "42-A", status := .inForce, vigor := "2012-11-27", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2012-11-27", refs := [] }
] }

/-- DRR 24/2012/A: Decreto Regulamentar Regional n.º 24/2012/A - Diário da República n.º 229/2012, Série I de 2012-11-27. -/
def a253573 : Act := { key := "DRR 24/2012/A", title := "Decreto Regulamentar Regional n.º 24/2012/A - Diário da República n.º 229/2012, Série I de 2012-11-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2012-11-27", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2012-11-27", refs := [] }
] }

/-- DL 255/2012: Decreto-Lei n.º 255/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253582 : Act := { key := "DL 255/2012", title := "Decreto-Lei n.º 255/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 385/2012: Portaria n.º 385/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253584 : Act := { key := "Portaria 385/2012", title := "Portaria n.º 385/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 387/2012: Portaria n.º 387/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253585 : Act := { key := "Portaria 387/2012", title := "Portaria n.º 387/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 388/2012: Portaria n.º 388/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253586 : Act := { key := "Portaria 388/2012", title := "Portaria n.º 388/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 389/2012: Portaria n.º 389/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253587 : Act := { key := "Portaria 389/2012", title := "Portaria n.º 389/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [{ act := "DL 163/2012", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 390/2012: Portaria n.º 390/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253588 : Act := { key := "Portaria 390/2012", title := "Portaria n.º 390/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 391/2012: Portaria n.º 391/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253589 : Act := { key := "Portaria 391/2012", title := "Portaria n.º 391/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-29", refs := [{ act := "Portaria 391/2012", art := "1", sub := "n1", ctx := "anexo" }, { act := "Portaria 391/2012", art := "1", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 392/2012: Portaria n.º 392/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253590 : Act := { key := "Portaria 392/2012", title := "Portaria n.º 392/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-29", refs := [{ act := "Portaria 392/2012", art := "3", sub := "n4", ctx := "anexo" }] }
] }

/-- Portaria 393/2012: Portaria n.º 393/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253591 : Act := { key := "Portaria 393/2012", title := "Portaria n.º 393/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 394/2012: Portaria n.º 394/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29. -/
def a253592 : Act := { key := "Portaria 394/2012", title := "Portaria n.º 394/2012 - Diário da República n.º 231/2012, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-29", refs := [{ act := "DL 79/2001", art := "6", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-29", refs := [{ act := "Portaria 394/2012", art := "5", sub := "l", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 394-A/2012: Portaria n.º 394-A/2012 - Diário da República n.º 231/2012, 1º Suplemento, Série I de 2012-11-29. -/
def a253610 : Act := { key := "Portaria 394-A/2012", title := "Portaria n.º 394-A/2012 - Diário da República n.º 231/2012, 1º Suplemento, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-29", refs := [{ act := "Portaria 394-A/2012", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-29", refs := [{ act := "DL 200/2006", art := "10", sub := "", ctx := "" }, { act := "Lei 53/2006", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- Portaria 394-B/2012: Portaria n.º 394-B/2012 - Diário da República n.º 231/2012, 1º Suplemento, Série I de 2012-11-29. -/
def a253611 : Act := { key := "Portaria 394-B/2012", title := "Portaria n.º 394-B/2012 - Diário da República n.º 231/2012, 1º Suplemento, Série I de 2012-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-29", refs := [{ act := "Portaria 394-B/2012", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-29", refs := [{ act := "DL 200/2006", art := "10", sub := "", ctx := "" }, { act := "Lei 53/2006", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2012-11-29", refs := [] }
] }

/-- DL 258/2012: Decreto-Lei n.º 258/2012 - Diário da República n.º 232/2012, Série I de 2012-11-30. -/
def a253623 : Act := { key := "DL 258/2012", title := "Decreto-Lei n.º 258/2012 - Diário da República n.º 232/2012, Série I de 2012-11-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-30", refs := [] }
] }

/-- Portaria 395/2012: Portaria n.º 395/2012 - Diário da República n.º 232/2012, Série I de 2012-11-30. -/
def a253624 : Act := { key := "Portaria 395/2012", title := "Portaria n.º 395/2012 - Diário da República n.º 232/2012, Série I de 2012-11-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-11-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-11-30", refs := [{ act := "DL 382/1999", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-11-30", refs := [{ act := "Portaria 395/2012", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "n2", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-11-30", refs := [{ act := "Portaria 395/2012", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "n4", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-11-30", refs := [{ act := "Portaria 395/2012", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2012-11-30", refs := [] }
] }

/-- Resolução da Assembleia Legislativa da Região Autónoma da Madeira 42/2012/M: Resolução da Assembleia Legislativa da Região Autónoma da Madeira n.º 42/2012/M - Diário da República n.º 233/2012, Série I de 2012-12-03. -/
def a253639 : Act := { key := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 42/2012/M", title := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira n.º 42/2012/M - Diário da República n.º 233/2012, Série I de 2012-12-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-12-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-12-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-12-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2012-12-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2012-12-03", refs := [] }
] }

/-- Portaria 396/2012: Portaria n.º 396/2012 - Diário da República n.º 234/2012, Série I de 2012-12-04. -/
def a253646 : Act := { key := "Portaria 396/2012", title := "Portaria n.º 396/2012 - Diário da República n.º 234/2012, Série I de 2012-12-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-12-04", refs := [{ act := "DL 10/2001", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-12-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-12-04", refs := [] }
] }

/-- Portaria 397/2012: Portaria n.º 397/2012 - Diário da República n.º 234/2012, Série I de 2012-12-04. -/
def a253647 : Act := { key := "Portaria 397/2012", title := "Portaria n.º 397/2012 - Diário da República n.º 234/2012, Série I de 2012-12-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-12-04", refs := [{ act := "DL 10/2001", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-12-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-12-04", refs := [] }
] }

/-- Lei 61/2012: Lei n.º 61/2012 - Diário da República n.º 235/2012, Série I de 2012-12-05. -/
def a253650 : Act := { key := "Lei 61/2012", title := "Lei n.º 61/2012 - Diário da República n.º 235/2012, Série I de 2012-12-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-12-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-12-05", refs := [] }
] }

/-- Portaria 399/2012: Portaria n.º 399/2012 - Diário da República n.º 235/2012, Série I de 2012-12-05. -/
def a253651 : Act := { key := "Portaria 399/2012", title := "Portaria n.º 399/2012 - Diário da República n.º 235/2012, Série I de 2012-12-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2012-12-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2012-12-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2012-12-05", refs := [] }
] }

end PtLaw.Acts