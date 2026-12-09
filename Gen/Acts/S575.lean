import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- RCM 56/1993: Resolução do Conselho de Ministros n.º 56/93 - Diário da República n.º 194/1993, Série I-B de 1993-08-19. -/
def a188536 : Act := { key := "RCM 56/1993", title := "Resolução do Conselho de Ministros n.º 56/93 - Diário da República n.º 194/1993, Série I-B de 1993-08-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-19", refs := [{ act := "DL 69/1990", art := "24", sub := "n1", ctx := "" }, { act := "DL 69/1990", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-19", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-08-19", refs := [{ act := "DL 448/1991", art := "5", sub := "", ctx := "" }, { act := "RCM 56/1993", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "11", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1993-08-19", refs := [{ act := "DL 47344/1966", art := "1376", sub := "", ctx := "" }, { act := "DL 196/1989", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1993-08-19", refs := [{ act := "DL 93/1990", art := "4", sub := "n2", ctx := "" }, { act := "RCM 56/1993", art := "29", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1993-08-19", refs := [{ act := "RCM 56/1993", art := "35", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1993-08-19", refs := [] }
] }

/-- Portaria 745/1993: Portaria n.º 745/93 - Diário da República n.º 194/1993, Série I-B de 1993-08-19. -/
def a188537 : Act := { key := "Portaria 745/1993", title := "Portaria n.º 745/93 - Diário da República n.º 194/1993, Série I-B de 1993-08-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-19", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-08-19", refs := [] }
] }

/-- RAR 27/1993: Resolução da Assembleia da República n.º 27/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20. -/
def a188552 : Act := { key := "RAR 27/1993", title := "Resolução da Assembleia da República n.º 27/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-20", refs := [{ act := "RAR 27/1993", art := "126", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-08-20", refs := [{ act := "RAR 27/1993", art := "81", sub := "a", ctx := "decreto" }, { act := "RAR 27/1993", art := "81", sub := "b", ctx := "decreto" }, { act := "RAR 27/1993", art := "81", sub := "d", ctx := "decreto" }, { act := "RAR 27/1993", art := "81", sub := "e", ctx := "decreto" }, { act := "RAR 27/1993", art := "81", sub := "f", ctx := "decreto" }, { act := "RAR 27/1993", art := "82", sub := "", ctx := "decreto" }, { act := "RAR 27/1993", art := "1", sub := "a", ctx := "decreto" }, { act := "RAR 27/1993", art := "1", sub := "b", ctx := "decreto" }, { act := "RAR 27/1993", art := "1", sub := "c", ctx := "decreto" }, { act := "RAR 27/1993", art := "4", sub := "n1", ctx := "decreto" }, { act := "RAR 27/1993", art := "4", sub := "n3", ctx := "decreto" }, { act := "RAR 27/1993", art := "4", sub := "n4", ctx := "decreto" }, { act := "RAR 27/1993", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-08-20", refs := [{ act := "RAR 27/1993", art := "2", sub := "n2", ctx := "decreto" }, { act := "RAR 27/1993", art := "2", sub := "n5", ctx := "decreto" }, { act := "RAR 27/1993", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 27/1993", art := "3", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1993-08-20", refs := [] }
] }

/-- Lei 62/1993: Lei n.º 62/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20. -/
def a188554 : Act := { key := "Lei 62/1993", title := "Lei n.º 62/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-20", refs := [] }
] }

/-- DL 286/1993: Decreto-Lei n.º 286/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20. -/
def a188555 : Act := { key := "DL 286/1993", title := "Decreto-Lei n.º 286/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-20", refs := [] }
] }

/-- Lei 60/1993: Lei n.º 60/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20. -/
def a188556 : Act := { key := "Lei 60/1993", title := "Lei n.º 60/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1993-08-20", refs := [{ act := "Lei 60/1993", art := "11", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1993-08-20", refs := [] }
] }

/-- Decreto 27/1993: Decreto n.º 27/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20. -/
def a188557 : Act := { key := "Decreto 27/1993", title := "Decreto n.º 27/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1993-08-20", refs := [] }
] }

/-- DL 288/1993: Decreto-Lei n.º 288/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20. -/
def a188558 : Act := { key := "DL 288/1993", title := "Decreto-Lei n.º 288/93 - Diário da República n.º 195/1993, Série I-A de 1993-08-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-20", refs := [{ act := "DL 288/1993", art := "5", sub := "", ctx := "decreto" }, { act := "DL 288/1993", art := "8", sub := "n11", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-20", refs := [{ act := "DL 288/1993", art := "4", sub := "n2", ctx := "decreto" }, { act := "DL 288/1993", art := "2", sub := "", ctx := "decreto" }, { act := "DL 288/1993", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-08-20", refs := [{ act := "DL 288/1993", art := "2", sub := "n2", ctx := "decreto" }, { act := "DL 288/1993", art := "2", sub := "n3", ctx := "decreto" }, { act := "DL 288/1993", art := "8", sub := "n13", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-08-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-20", refs := [] }
] }

/-- Lei 63/1993: Lei n.º 63/93 - Diário da República n.º 196/1993, Série I-A de 1993-08-21. -/
def a188559 : Act := { key := "Lei 63/1993", title := "Lei n.º 63/93 - Diário da República n.º 196/1993, Série I-A de 1993-08-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-21", refs := [] }
] }

/-- Portaria 750/1993: Portaria n.º 750/93 - Diário da República n.º 197/1993, Série I-B de 1993-08-23. -/
def a188563 : Act := { key := "Portaria 750/1993", title := "Portaria n.º 750/93 - Diário da República n.º 197/1993, Série I-B de 1993-08-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-23", refs := [{ act := "DL 71/2009", art := "96", sub := "", ctx := "" }, { act := "DL 71/2009", art := "83", sub := "n2", ctx := "" }, { act := "DL 71/2009", art := "83", sub := "n3", ctx := "" }, { act := "DL 71/2009", art := "83", sub := "n4", ctx := "" }, { act := "DL 71/2009", art := "168", sub := "", ctx := "" }, { act := "DL 71/2009", art := "282", sub := "", ctx := "" }] }
] }

/-- DL 291/1993: Decreto-Lei n.º 291/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24. -/
def a188568 : Act := { key := "DL 291/1993", title := "Decreto-Lei n.º 291/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1993-08-24", refs := [] }
] }

/-- DL 290/1993: Decreto-Lei n.º 290/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24. -/
def a188569 : Act := { key := "DL 290/1993", title := "Decreto-Lei n.º 290/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-08-24", refs := [] }
] }

/-- DL 292/1993: Decreto-Lei n.º 292/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24. -/
def a188571 : Act := { key := "DL 292/1993", title := "Decreto-Lei n.º 292/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-08-24", refs := [] }
] }

/-- DLR 13/1993/M: Decreto Legislativo Regional n.º 13/93/M - Diário da República n.º 198/1993, Série I-A de 1993-08-24. -/
def a188572 : Act := { key := "DLR 13/1993/M", title := "Decreto Legislativo Regional n.º 13/93/M - Diário da República n.º 198/1993, Série I-A de 1993-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-24", refs := [{ act := "DL 139-A/1990", art := "121", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-24", refs := [] }
] }

/-- DL 293/1993: Decreto-Lei n.º 293/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24. -/
def a188573 : Act := { key := "DL 293/1993", title := "Decreto-Lei n.º 293/93 - Diário da República n.º 198/1993, Série I-A de 1993-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-24", refs := [{ act := "DL 293/1993", art := "1", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-24", refs := [{ act := "DL 293/1993", art := "1", sub := "n2/b", ctx := "decreto" }, { act := "DL 293/1993", art := "1", sub := "n2/c", ctx := "decreto" }, { act := "DL 293/1993", art := "1", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-24", refs := [{ act := "DL 293/1993", art := "1", sub := "n2/e", ctx := "decreto" }, { act := "DL 293/1993", art := "1", sub := "n2/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-24", refs := [{ act := "DL 293/1993", art := "1", sub := "n2/g", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-08-24", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-08-24", refs := [] }
] }

/-- DL 294/1993: Decreto-Lei n.º 294/93 - Diário da República n.º 199/1993, Série I-A de 1993-08-25. -/
def a188585 : Act := { key := "DL 294/1993", title := "Decreto-Lei n.º 294/93 - Diário da República n.º 199/1993, Série I-A de 1993-08-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-25", refs := [{ act := "DL 294/1993", art := "11", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-25", refs := [{ act := "Lei 82-E/2014", art := "14", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-25", refs := [{ act := "DL 382/1989", art := "12", sub := "", ctx := "" }] }
] }

/-- DL 295/1993: Decreto-Lei n.º 295/93 - Diário da República n.º 199/1993, Série I-A de 1993-08-25. -/
def a188586 : Act := { key := "DL 295/1993", title := "Decreto-Lei n.º 295/93 - Diário da República n.º 199/1993, Série I-A de 1993-08-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-08-25", refs := [] }
] }

/-- DL 296/1993: Decreto-Lei n.º 296/93 - Diário da República n.º 199/1993, Série I-A de 1993-08-25. -/
def a188587 : Act := { key := "DL 296/1993", title := "Decreto-Lei n.º 296/93 - Diário da República n.º 199/1993, Série I-A de 1993-08-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-08-25", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-08-25", refs := [] }
] }

/-- DLR 14/1993/M: Decreto Legislativo Regional n.º 14/93/M - Diário da República n.º 200/1993, Série I-A de 1993-08-26. -/
def a188609 : Act := { key := "DLR 14/1993/M", title := "Decreto Legislativo Regional n.º 14/93/M - Diário da República n.º 200/1993, Série I-A de 1993-08-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-26", refs := [] }
] }

/-- DL 297/1993: Decreto-Lei n.º 297/93 - Diário da República n.º 200/1993, Série I-A de 1993-08-26. -/
def a188610 : Act := { key := "DL 297/1993", title := "Decreto-Lei n.º 297/93 - Diário da República n.º 200/1993, Série I-A de 1993-08-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1993-08-26", refs := [] }
] }

/-- DRR 15/1993/A: Decreto Regulamentar Regional n.º 15/93/A - Diário da República n.º 200/1993, Série I-B de 1993-08-26. -/
def a188612 : Act := { key := "DRR 15/1993/A", title := "Decreto Regulamentar Regional n.º 15/93/A - Diário da República n.º 200/1993, Série I-B de 1993-08-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-26", refs := [{ act := "DRR 15/1993/A", art := "4", sub := "n2/c", ctx := "decreto" }, { act := "DRR 15/1993/A", art := "5", sub := "n6/a", ctx := "decreto" }, { act := "DRR 15/1993/A", art := "5", sub := "n6/b", ctx := "decreto" }, { act := "DRR 15/1993/A", art := "5", sub := "n13", ctx := "decreto" }, { act := "DRR 15/1993/A", art := "7", sub := "n1", ctx := "decreto" }, { act := "DRR 15/1993/A", art := "21", sub := "n1", ctx := "decreto" }, { act := "DRR 15/1993/A", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-26", refs := [] }
] }

/-- DRR 26/1993/M: Decreto Regulamentar Regional n.º 26/93/M - Diário da República n.º 200/1993, Série I-B de 1993-08-26. -/
def a188613 : Act := { key := "DRR 26/1993/M", title := "Decreto Regulamentar Regional n.º 26/93/M - Diário da República n.º 200/1993, Série I-B de 1993-08-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-26", refs := [{ act := "DL 81/1991", art := "4", sub := "n2/c", ctx := "" }, { act := "DL 81/1991", art := "5", sub := "n6/a", ctx := "" }, { act := "DL 81/1991", art := "5", sub := "n6/b", ctx := "" }, { act := "DRR 26/1993/M", art := "5", sub := "n13", ctx := "decreto" }, { act := "DL 81/1991", art := "7", sub := "n1", ctx := "" }, { act := "DL 81/1991", art := "21", sub := "n1", ctx := "" }, { act := "DL 81/1991", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-26", refs := [] }
] }

/-- Lei 65/1993: Lei n.º 65/93 - Diário da República n.º 200/1993, Série I-A de 1993-08-26. -/
def a188614 : Act := { key := "Lei 65/1993", title := "Lei n.º 65/93 - Diário da República n.º 200/1993, Série I-A de 1993-08-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-26", refs := [{ act := "Lei 65/1993", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-08-26", refs := [{ act := "Lei 65/1993", art := "8", sub := "n3", ctx := "decreto" }, { act := "Lei 65/1993", art := "8", sub := "", ctx := "decreto" }, { act := "Lei 65/1993", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1993-08-26", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1993-08-26", refs := [] }
] }

/-- Portaria 763/1993: Portaria n.º 763/93 - Diário da República n.º 201/1993, Série I-B de 1993-08-27. -/
def a188618 : Act := { key := "Portaria 763/1993", title := "Portaria n.º 763/93 - Diário da República n.º 201/1993, Série I-B de 1993-08-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DL 73/1990", art := "32", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1993-08-27", refs := [] }
] }

/-- Resolução 12/1993/M: RESOLUÇÃO n.º 12/93/M - DIARIO DA REPUBLICA - 1.ª SERIE B, Nº 201, de 27.08.1993, Pág. 4566 -/
def a188619 : Act := { key := "Resolução 12/1993/M", title := "RESOLUÇÃO n.º 12/93/M - DIARIO DA REPUBLICA - 1.ª SERIE B, Nº 201, de 27.08.1993, Pág. 4566", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-27", refs := [] }
] }

/-- DRR 27/1993/M: Decreto Regulamentar Regional n.º 27/93/M - Diário da República n.º 201/1993, Série I-B de 1993-08-27. -/
def a188620 : Act := { key := "DRR 27/1993/M", title := "Decreto Regulamentar Regional n.º 27/93/M - Diário da República n.º 201/1993, Série I-B de 1993-08-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-27", refs := [] }
] }

/-- DR 26/1993: Decreto Regulamentar n.º 26/93 - Diário da República n.º 201/1993, Série I-B de 1993-08-27. -/
def a188621 : Act := { key := "DR 26/1993", title := "Decreto Regulamentar n.º 26/93 - Diário da República n.º 201/1993, Série I-B de 1993-08-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DL 176-A/1988", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "39", sub := "", ctx := "decreto" }, { act := "DL 448/1991", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "9", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "9", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "12", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "17", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "43", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "13", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DL 69/1990", art := "28", sub := "", ctx := "" }, { act := "DL 448/1991", art := "41", sub := "", ctx := "" }, { act := "DR 26/1993", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "41", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "38", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "38", sub := "n1", ctx := "decreto" }, { act := "DR 26/1993", art := "38", sub := "n4", ctx := "decreto" }, { act := "DR 26/1993", art := "38", sub := "n7", ctx := "decreto" }, { act := "DR 26/1993", art := "38", sub := "n8", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "49", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1993-08-27", refs := [{ act := "Lei 13/1985", art := "8", sub := "", ctx := "" }, { act := "DR 26/1993", art := "47", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "47", sub := "d", ctx := "decreto" }, { act := "DR 26/1993", art := "47", sub := "e", ctx := "decreto" }, { act := "DR 26/1993", art := "47", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1993-08-27", refs := [{ act := "DR 26/1993", art := "9", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "13", sub := "n3", ctx := "decreto" }, { act := "DR 26/1993", art := "13", sub := "n4", ctx := "decreto" }, { act := "DR 26/1993", art := "14", sub := "n3", ctx := "decreto" }, { act := "DR 26/1993", art := "14", sub := "n4", ctx := "decreto" }, { act := "DR 26/1993", art := "16", sub := "n2", ctx := "decreto" }, { act := "DR 26/1993", art := "17", sub := "n2", ctx := "decreto" }, { act := "DR 26/1993", art := "18", sub := "n2", ctx := "decreto" }, { act := "DR 26/1993", art := "26", sub := "n4", ctx := "decreto" }, { act := "DR 26/1993", art := "27", sub := "n2", ctx := "decreto" }, { act := "DR 26/1993", art := "28", sub := "n2", ctx := "decreto" }, { act := "DR 26/1993", art := "29", sub := "n2", ctx := "decreto" }, { act := "DR 26/1993", art := "32", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "33", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "34", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "35", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "36", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "46", sub := "", ctx := "decreto" }, { act := "DR 26/1993", art := "49", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1993-08-27", refs := [] }
] }

/-- Resolução da Assembleia Legislativa Regional 12/1993/M: Resolução da Assembleia Legislativa Regional n.º 12/93/M - Diário da República n.º 201/1993, Série I-B de 1993-08-27. -/
def a188623 : Act := { key := "Resolução da Assembleia Legislativa Regional 12/1993/M", title := "Resolução da Assembleia Legislativa Regional n.º 12/93/M - Diário da República n.º 201/1993, Série I-B de 1993-08-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-27", refs := [] }
] }

/-- Lei 67/1993: Lei n.º 67/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31. -/
def a188654 : Act := { key := "Lei 67/1993", title := "Lei n.º 67/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-31", refs := [{ act := "Lei 1/1985", art := "4", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-31", refs := [] }
] }

/-- DL 302/1993: Decreto-Lei n.º 302/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31. -/
def a188655 : Act := { key := "DL 302/1993", title := "Decreto-Lei n.º 302/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1993-08-31", refs := [{ act := "DR 56/1984", art := "6", sub := "n1/g", ctx := "" }] }
] }

/-- DL 300/1993: Decreto-Lei n.º 300/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31. -/
def a188656 : Act := { key := "DL 300/1993", title := "Decreto-Lei n.º 300/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1993-08-31", refs := [{ act := "DL 300/1993", art := "30", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-31", refs := [] }
] }

/-- DL 299/1993: Decreto-Lei n.º 299/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31. -/
def a188657 : Act := { key := "DL 299/1993", title := "Decreto-Lei n.º 299/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-31", refs := [] }
] }

/-- Lei 66/1993: Lei n.º 66/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31. -/
def a188658 : Act := { key := "Lei 66/1993", title := "Lei n.º 66/93 - Diário da República n.º 204/1993, Série I-A de 1993-08-31.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-08-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-08-31", refs := [] }
] }

/-- DL 307/1993: Decreto-Lei n.º 307/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01. -/
def a188662 : Act := { key := "DL 307/1993", title := "Decreto-Lei n.º 307/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1993-09-01", refs := [] }
] }

/-- DL 303/1993: Decreto-Lei n.º 303/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01. -/
def a188664 : Act := { key := "DL 303/1993", title := "Decreto-Lei n.º 303/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-01", refs := [] }
] }

/-- DL 305/1993: Decreto-Lei n.º 305/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01. -/
def a188665 : Act := { key := "DL 305/1993", title := "Decreto-Lei n.º 305/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-01", refs := [] }
] }

/-- DL 306/1993: Decreto-Lei n.º 306/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01. -/
def a188666 : Act := { key := "DL 306/1993", title := "Decreto-Lei n.º 306/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-01", refs := [] }
] }

/-- DL 304/1993: Decreto-Lei n.º 304/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01. -/
def a188669 : Act := { key := "DL 304/1993", title := "Decreto-Lei n.º 304/93 - Diário da República n.º 205/1993, Série I-A de 1993-09-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1993-09-01", refs := [{ act := "DL 304/1993", art := "50", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-01", refs := [{ act := "Decreto 360/1971", art := "50", sub := "n2", ctx := "" }, { act := "DL 459/1979", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-01", refs := [{ act := "DL 304/1993", art := "3", sub := "", ctx := "decreto" }] }
] }

/-- DL 309/1993: Decreto-Lei n.º 309/93 - Diário da República n.º 206/1993, Série I-A de 1993-09-02. -/
def a188671 : Act := { key := "DL 309/1993", title := "Decreto-Lei n.º 309/93 - Diário da República n.º 206/1993, Série I-A de 1993-09-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1993-09-02", refs := [] }
] }

/-- DL 308/1993: Decreto-Lei n.º 308/93 - Diário da República n.º 206/1993, Série I-A de 1993-09-02. -/
def a188672 : Act := { key := "DL 308/1993", title := "Decreto-Lei n.º 308/93 - Diário da República n.º 206/1993, Série I-A de 1993-09-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1993-09-02", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1993-09-02", refs := [] }
] }

/-- DRR 28/1993/M: Decreto Regulamentar Regional n.º 28/93/M - Diário da República n.º 207/1993, Série I-B de 1993-09-03. -/
def a188686 : Act := { key := "DRR 28/1993/M", title := "Decreto Regulamentar Regional n.º 28/93/M - Diário da República n.º 207/1993, Série I-B de 1993-09-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-09-03", refs := [{ act := "DRR 7/1992/M", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-09-03", refs := [{ act := "DRR 7/1992/M", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-09-03", refs := [] }
] }

/-- DR 27/1993: Decreto Regulamentar n.º 27/93 - Diário da República n.º 207/1993, Série I-B de 1993-09-03. -/
def a188687 : Act := { key := "DR 27/1993", title := "Decreto Regulamentar n.º 27/93 - Diário da República n.º 207/1993, Série I-B de 1993-09-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-09-03", refs := [] }
] }

/-- Portaria 774/1993: Portaria n.º 774/93 - Diário da República n.º 207/1993, Série I-B de 1993-09-03. -/
def a188688 : Act := { key := "Portaria 774/1993", title := "Portaria n.º 774/93 - Diário da República n.º 207/1993, Série I-B de 1993-09-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1993-09-03", refs := [] }
] }

/-- Portaria 777/1993: Portaria n.º 777/93 - Diário da República n.º 207/1993, Série I-B de 1993-09-03. -/
def a188691 : Act := { key := "Portaria 777/1993", title := "Portaria n.º 777/93 - Diário da República n.º 207/1993, Série I-B de 1993-09-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-09-03", refs := [] }
] }

/-- DRR 16/1993/A: Decreto Regulamentar Regional n.º 16/93/A - Diário da República n.º 207/1993, 1º Suplemento, Série I-B de 1993-09-03. -/
def a188694 : Act := { key := "DRR 16/1993/A", title := "Decreto Regulamentar Regional n.º 16/93/A - Diário da República n.º 207/1993, 1º Suplemento, Série I-B de 1993-09-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-03", refs := [{ act := "DRg 3/1978/A", art := "20", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-03", refs := [{ act := "DLR 36/1988/A", art := "4", sub := "n3", ctx := "" }, { act := "DLR 1/1993/A", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-03", refs := [{ act := "DRR 16/1993/A", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-09-03", refs := [{ act := "DRR 1/1984/A", art := "4", sub := "n9", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-09-03", refs := [{ act := "DLR 3/1988/A", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-09-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-09-03", refs := [] }
] }

/-- DR 28/1993: Decreto Regulamentar n.º 28/93 - Diário da República n.º 209/1993, Série I-B de 1993-09-06. -/
def a188714 : Act := { key := "DR 28/1993", title := "Decreto Regulamentar n.º 28/93 - Diário da República n.º 209/1993, Série I-B de 1993-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-06", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-06", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-06", refs := [] }
] }

/-- Portaria 806/1993: Portaria n.º 806/93 - Diário da República n.º 210/1993, Série I-B de 1993-09-07. -/
def a188745 : Act := { key := "Portaria 806/1993", title := "Portaria n.º 806/93 - Diário da República n.º 210/1993, Série I-B de 1993-09-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-09-07", refs := [] }
] }

/-- Decreto 28/1993: Decreto n.º 28/93 - Diário da República n.º 210/1993, Série I-B de 1993-09-07. -/
def a188751 : Act := { key := "Decreto 28/1993", title := "Decreto n.º 28/93 - Diário da República n.º 210/1993, Série I-B de 1993-09-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-07", refs := [{ act := "Decreto 28/1993", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 34/1993: DECRETO n.º 34/93 - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº [235], de 07.09.1993, Pág. 5619 -/
def a188752 : Act := { key := "Decreto 34/1993", title := "DECRETO n.º 34/93 - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº [235], de 07.09.1993, Pág. 5619", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1993-09-07", refs := [] }
] }

/-- DL 311/1993: Decreto-Lei n.º 311/93 - Diário da República n.º 212/1993, Série I-A de 1993-09-09. -/
def a188773 : Act := { key := "DL 311/1993", title := "Decreto-Lei n.º 311/93 - Diário da República n.º 212/1993, Série I-A de 1993-09-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1993-09-09", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1993-09-09", refs := [] }
] }

/-- DRR 29/1993/M: Decreto Regulamentar Regional n.º 29/93/M - Diário da República n.º 212/1993, Série I-B de 1993-09-09. -/
def a188776 : Act := { key := "DRR 29/1993/M", title := "Decreto Regulamentar Regional n.º 29/93/M - Diário da República n.º 212/1993, Série I-B de 1993-09-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-09", refs := [] }
] }

/-- DL 310/1993: Decreto-Lei n.º 310/93 - Diário da República n.º 212/1993, Série I-A de 1993-09-09. -/
def a188778 : Act := { key := "DL 310/1993", title := "Decreto-Lei n.º 310/93 - Diário da República n.º 212/1993, Série I-A de 1993-09-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-09", refs := [{ act := "DL 310/1993", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-09", refs := [] }
] }

/-- Portaria 843/1993: Portaria n.º 843/93 - Diário da República n.º 212/1993, Série I-B de 1993-09-09. -/
def a188779 : Act := { key := "Portaria 843/1993", title := "Portaria n.º 843/93 - Diário da República n.º 212/1993, Série I-B de 1993-09-09.", articles := [
    { ctx := "decreto", label := "35-A", status := .inForce, vigor := "1993-09-09", refs := [] }
] }

/-- Portaria 846/1993: Portaria n.º 846/93 - Diário da República n.º 213/1993, Série I-B de 1993-09-10. -/
def a188803 : Act := { key := "Portaria 846/1993", title := "Portaria n.º 846/93 - Diário da República n.º 213/1993, Série I-B de 1993-09-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1993-09-10", refs := [] }
] }

/-- Portaria 847/1993: Portaria n.º 847/93 - Diário da República n.º 213/1993, Série I-B de 1993-09-10. -/
def a188805 : Act := { key := "Portaria 847/1993", title := "Portaria n.º 847/93 - Diário da República n.º 213/1993, Série I-B de 1993-09-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1993-09-10", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1993-09-10", refs := [] }
] }

/-- DN 265/1993: Despacho Normativo n.º 265/93 - Diário da República n.º 214/1993, Série I-B de 1993-09-11. -/
def a188809 : Act := { key := "DN 265/1993", title := "Despacho Normativo n.º 265/93 - Diário da República n.º 214/1993, Série I-B de 1993-09-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 265/1993", art := "3", sub := "n1", ctx := "decreto" }, { act := "DN 265/1993", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 265/1993", art := "1", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 265/1993", art := "1", sub := "a", ctx := "decreto" }, { act := "DN 265/1993", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 265/1993", art := "2", sub := "n1/d", ctx := "decreto" }, { act := "DN 265/1993", art := "2", sub := "n1/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 265/1993", art := "7", sub := "", ctx := "decreto" }, { act := "DN 265/1993", art := "1", sub := "a", ctx := "decreto" }, { act := "DN 265/1993", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 265/1993", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 265/1993", art := "8", sub := "n3", ctx := "decreto" }, { act := "DN 265/1993", art := "8", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-09-11", refs := [] }
] }

/-- DN 266/1993: Despacho Normativo n.º 266/93 - Diário da República n.º 214/1993, Série I-B de 1993-09-11. -/
def a188810 : Act := { key := "DN 266/1993", title := "Despacho Normativo n.º 266/93 - Diário da República n.º 214/1993, Série I-B de 1993-09-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "12", sub := "n1", ctx := "decreto" }, { act := "DN 266/1993", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "19", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "25", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "23", sub := "n4/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1993-09-11", refs := [{ act := "DN 266/1993", art := "15", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1993-09-11", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1993-09-11", refs := [] }
] }

/-- DLR 17/1993/M: Decreto Legislativo Regional n.º 17/93/M - Diário da República n.º 215/1993, Série I-A de 1993-09-13. -/
def a188817 : Act := { key := "DLR 17/1993/M", title := "Decreto Legislativo Regional n.º 17/93/M - Diário da República n.º 215/1993, Série I-A de 1993-09-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1993-09-13", refs := [] }
] }

/-- DLR 18/1993/M: Decreto Legislativo Regional n.º 18/93/M - Diário da República n.º 215/1993, Série I-A de 1993-09-13. -/
def a188818 : Act := { key := "DLR 18/1993/M", title := "Decreto Legislativo Regional n.º 18/93/M - Diário da República n.º 215/1993, Série I-A de 1993-09-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1993-09-13", refs := [{ act := "DRR 3/1993/M", art := "4", sub := "n1/c", ctx := "" }, { act := "DRR 3/1993/M", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1993-09-13", refs := [{ act := "DLR 18/1993/M", art := "1", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1993-09-13", refs := [{ act := "DLR 18/1993/M", art := "22", sub := "n2", ctx := "" }] }
] }

/-- DLR 16/1993/M: Decreto Legislativo Regional n.º 16/93/M - Diário da República n.º 215/1993, Série I-A de 1993-09-13. -/
def a188819 : Act := { key := "DLR 16/1993/M", title := "Decreto Legislativo Regional n.º 16/93/M - Diário da República n.º 215/1993, Série I-A de 1993-09-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1993-09-13", refs := [{ act := "DLR 16/1993/M", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1993-09-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1993-09-13", refs := [] }
] }

end PtLaw.Acts