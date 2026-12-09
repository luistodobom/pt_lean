import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 346/1995: Portaria n.º 346/95 - Diário da República n.º 94/1995, Série I-B de 1995-04-21. -/
def a195246 : Act := { key := "Portaria 346/1995", title := "Portaria n.º 346/95 - Diário da República n.º 94/1995, Série I-B de 1995-04-21.", articles := [
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-21", refs := [] }
] }

/-- DL 80/1995: Decreto-Lei n.º 80/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22. -/
def a195248 : Act := { key := "DL 80/1995", title := "Decreto-Lei n.º 80/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-22", refs := [] }
] }

/-- Decreto 9/1995: Decreto n.º 9/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22. -/
def a195249 : Act := { key := "Decreto 9/1995", title := "Decreto n.º 9/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Decreto 9/1995", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-22", refs := [] }
] }

/-- Lei 11/1995: Lei n.º 11/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22. -/
def a195250 : Act := { key := "Lei 11/1995", title := "Lei n.º 11/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "38", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "109", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-22", refs := [{ act := "DL 406/1974", art := "14", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "70-A", sub := "", ctx := "decreto" }, { act := "Lei 11/1995", art := "70-B", sub := "", ctx := "decreto" }, { act := "Lei 11/1995", art := "70-C", sub := "", ctx := "decreto" }, { act := "Lei 11/1995", art := "74", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "87", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "35", sub := "n3", ctx := "decreto" }, { act := "Lei 11/1995", art := "85", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "70-B", sub := "", ctx := "decreto" }, { act := "Lei 11/1995", art := "70-C", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "40-A", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "41-A", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "40-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "70-A", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "40-A", sub := "", ctx := "decreto" }, { act := "Lei 11/1995", art := "41-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "70-B", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "87", sub := "n1", ctx := "decreto" }, { act := "Lei 11/1995", art := "87", sub := "n2", ctx := "decreto" }, { act := "Lei 11/1995", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "70-C", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "70-A", sub := "n1/d", ctx := "decreto" }, { act := "Lei 11/1995", art := "70-A", sub := "n1/e", ctx := "decreto" }, { act := "Lei 11/1995", art := "70-A", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "77-A", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "70-B", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "123-A", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "123-B", status := .inForce, vigor := "1995-04-22", refs := [{ act := "Lei 11/1995", art := "3", sub := "", ctx := "decreto" }, { act := "Lei 11/1995", art := "70-B", sub := "n7", ctx := "decreto" }] }
] }

/-- DL 81/1995: Decreto-Lei n.º 81/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22. -/
def a195251 : Act := { key := "DL 81/1995", title := "Decreto-Lei n.º 81/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-22", refs := [{ act := "DL 81/1995", art := "57", sub := "", ctx := "decreto" }, { act := "DL 81/1995", art := "21", sub := "", ctx := "" }, { act := "DL 81/1995", art := "22", sub := "", ctx := "" }, { act := "DL 81/1995", art := "23", sub := "", ctx := "" }, { act := "DL 81/1995", art := "27", sub := "", ctx := "" }, { act := "DL 81/1995", art := "28", sub := "", ctx := "" }, { act := "DL 81/1995", art := "26", sub := "", ctx := "" }, { act := "DL 81/1995", art := "29", sub := "", ctx := "" }, { act := "DL 81/1995", art := "30", sub := "", ctx := "" }, { act := "DL 81/1995", art := "32", sub := "", ctx := "" }, { act := "DL 81/1995", art := "33", sub := "", ctx := "" }, { act := "DL 81/1995", art := "40", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-22", refs := [] }
] }

/-- DL 82/1995: Decreto-Lei n.º 82/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22. -/
def a195252 : Act := { key := "DL 82/1995", title := "Decreto-Lei n.º 82/95 - Diário da República n.º 95/1995, Série I-A de 1995-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-04-22", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1995-04-22", refs := [] }
] }

/-- RCM 38-A/1995: Resolução do Conselho de Ministros n.º 38-A/95 - Diário da República n.º 96/1995, 1º Suplemento, Série I-B de 1995-04-24. -/
def a195268 : Act := { key := "RCM 38-A/1995", title := "Resolução do Conselho de Ministros n.º 38-A/95 - Diário da República n.º 96/1995, 1º Suplemento, Série I-B de 1995-04-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-24", refs := [{ act := "Lei 11/1990", art := "6", sub := "", ctx := "" }, { act := "Lei 11/1990", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "9", sub := "n2", ctx := "decreto" }, { act := "Lei 11/1990", art := "13", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "9", sub := "n1/a", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "9", sub := "n1/b", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "26", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "21", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "27", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "17", sub := "n3", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "18", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "10", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "1", sub := "n6", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "1", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "1", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "8", sub := "n1/c", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "4", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "21", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "25", sub := "n3", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "31", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "26", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "10", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "10", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "8", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "13", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "10", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "17", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "12", sub := "", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "6", sub := "", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "8", sub := "n1/a", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "8", sub := "n1/b", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "15", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "15", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "17", sub := "n3", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "18", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "9", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "31", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "11", sub := "n3", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "21", sub := "n1/c", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "23", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "23", sub := "n3", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "31", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "11", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "21", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "6", sub := "n2/b", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "11", sub := "n3", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "31", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "21", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-24", refs := [{ act := "DL 57/1995", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "2", sub := "n1/b", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "2", sub := "n1/c", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "21", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "27", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-24", refs := [{ act := "RCM 38-A/1995", art := "26", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "6", sub := "n2/b", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "2", sub := "n1/b", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "2", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-24", refs := [{ act := "DL 57/1995", art := "3", sub := "", ctx := "" }, { act := "RCM 38-A/1995", art := "21", sub := "n1", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "27", sub := "n2", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "2", sub := "n1/b", ctx := "decreto" }, { act := "RCM 38-A/1995", art := "2", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-24", refs := [{ act := "DL 57/1995", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-24", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-24", refs := [] }
] }

/-- DL 83/1995: Decreto-Lei n.º 83/95 - Diário da República n.º 97/1995, Série I-A de 1995-04-26. -/
def a195282 : Act := { key := "DL 83/1995", title := "Decreto-Lei n.º 83/95 - Diário da República n.º 97/1995, Série I-A de 1995-04-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-26", refs := [{ act := "DL 83/1995", art := "1", sub := "", ctx := "decreto" }, { act := "DL 83/1995", art := "2", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-26", refs := [{ act := "DL 83/1995", art := "2", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-26", refs := [{ act := "DL 83/1995", art := "3", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-26", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-26", refs := [] }
] }

/-- DR 8/1995: Decreto Regulamentar n.º 8/95 - Diário da República n.º 97/1995, Série I-B de 1995-04-26. -/
def a195290 : Act := { key := "DR 8/1995", title := "Decreto Regulamentar n.º 8/95 - Diário da República n.º 97/1995, Série I-B de 1995-04-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-26", refs := [{ act := "DR 13/1988", art := "1", sub := "n2", ctx := "" }] }
] }

/-- RCM 40/1995: Resolução do Conselho de Ministros n.º 40/95 - Diário da República n.º 98/1995, Série I-B de 1995-04-27. -/
def a195292 : Act := { key := "RCM 40/1995", title := "Resolução do Conselho de Ministros n.º 40/95 - Diário da República n.º 98/1995, Série I-B de 1995-04-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "16", sub := "n3/g", ctx := "decreto" }, { act := "RCM 40/1995", art := "16", sub := "n3/a", ctx := "decreto" }, { act := "RCM 40/1995", art := "16", sub := "n3/f", ctx := "decreto" }, { act := "RCM 40/1995", art := "17", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "9", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "1", sub := "n4", ctx := "decreto" }, { act := "RCM 40/1995", art := "4", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "20", sub := "n2", ctx := "decreto" }, { act := "RCM 40/1995", art := "26", sub := "n1", ctx := "decreto" }, { act := "RCM 40/1995", art := "16", sub := "n3", ctx := "decreto" }, { act := "RCM 40/1995", art := "17", sub := "n2", ctx := "decreto" }, { act := "RCM 40/1995", art := "14", sub := "", ctx := "decreto" }, { act := "RCM 40/1995", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 40/1995", art := "9", sub := "n1", ctx := "decreto" }, { act := "RCM 40/1995", art := "9", sub := "n2", ctx := "decreto" }, { act := "RCM 40/1995", art := "8", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "12", sub := "n1", ctx := "decreto" }, { act := "RCM 40/1995", art := "9", sub := "n2", ctx := "decreto" }, { act := "RCM 40/1995", art := "16", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "4", sub := "n2", ctx := "decreto" }, { act := "RCM 40/1995", art := "4", sub := "n5", ctx := "decreto" }, { act := "RCM 40/1995", art := "11", sub := "", ctx := "decreto" }, { act := "RCM 40/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 40/1995", art := "9", sub := "", ctx := "decreto" }, { act := "RCM 40/1995", art := "1", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "6", sub := "", ctx := "decreto" }, { act := "RCM 40/1995", art := "8", sub := "n1/a", ctx := "decreto" }, { act := "RCM 40/1995", art := "14", sub := "n2", ctx := "decreto" }, { act := "RCM 40/1995", art := "14", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "17", sub := "n3", ctx := "decreto" }, { act := "RCM 40/1995", art := "17", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "17", sub := "n3", ctx := "decreto" }, { act := "RCM 40/1995", art := "17", sub := "n4", ctx := "decreto" }, { act := "RCM 40/1995", art := "26", sub := "n1", ctx := "decreto" }, { act := "RCM 40/1995", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "20", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "20", sub := "n2", ctx := "decreto" }, { act := "RCM 40/1995", art := "10", sub := "n3", ctx := "decreto" }, { act := "RCM 40/1995", art := "26", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "23", sub := "", ctx := "decreto" }, { act := "RCM 40/1995", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-27", refs := [{ act := "RCM 40/1995", art := "23", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-27", refs := [] }
] }

/-- Portaria 366-A/1995: Portaria n.º 366-A/95 - Diário da República n.º 98/1995, 1º Suplemento, Série I-B de 1995-04-27. -/
def a195296 : Act := { key := "Portaria 366-A/1995", title := "Portaria n.º 366-A/95 - Diário da República n.º 98/1995, 1º Suplemento, Série I-B de 1995-04-27.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "7", sub := "n2", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "8", sub := "", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "9", sub := "n2", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "14", sub := "n2", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "20", sub := "", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "21", sub := "", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "24", sub := "n2", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "27", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "16", sub := "b", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "3", sub := "", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "23", sub := "n2/a", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "23", sub := "n2/b", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "23", sub := "n2/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1995-04-27", refs := [{ act := "Portaria 366-A/1995", art := "18", sub := "", ctx := "anexo" }, { act := "Portaria 366-A/1995", art := "27", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1995-04-27", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1995-04-27", refs := [] }
] }

/-- DL 85/1995: Decreto-Lei n.º 85/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28. -/
def a195322 : Act := { key := "DL 85/1995", title := "Decreto-Lei n.º 85/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1995-04-28", refs := [] }
] }

/-- DL 86/1995: Decreto-Lei n.º 86/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28. -/
def a195323 : Act := { key := "DL 86/1995", title := "Decreto-Lei n.º 86/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DL 86/1995", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DL 86/1995", art := "1", sub := "", ctx := "decreto" }, { act := "DL 86/1995", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DL 417/1983", art := "1", sub := "n4", ctx := "" }, { act := "DL 417/1983", art := "1", sub := "n5", ctx := "" }] }
] }

/-- Portaria 372/1995: Portaria n.º 372/95 - Diário da República n.º 99/1995, Série I-B de 1995-04-28. -/
def a195327 : Act := { key := "Portaria 372/1995", title := "Portaria n.º 372/95 - Diário da República n.º 99/1995, Série I-B de 1995-04-28.", articles := [
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "9-A", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "9-B", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "15-A", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "18-A", status := .inForce, vigor := "1995-04-28", refs := [] }
] }

/-- Decreto 10/1995: Decreto n.º 10/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28. -/
def a195331 : Act := { key := "Decreto 10/1995", title := "Decreto n.º 10/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-28", refs := [] }
] }

/-- DL 84/1995: Decreto-Lei n.º 84/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28. -/
def a195333 : Act := { key := "DL 84/1995", title := "Decreto-Lei n.º 84/95 - Diário da República n.º 99/1995, Série I-A de 1995-04-28.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DL 407/1990", art := "3", sub := "", ctx := "" }, { act := "DL 407/1990", art := "4", sub := "", ctx := "" }, { act := "DL 407/1990", art := "1", sub := "", ctx := "" }] }
] }

/-- DLR 6/1995/A: Decreto Legislativo Regional n.º 6/95/A - Diário da República n.º 99/1995, Série I-A de 1995-04-28. -/
def a195334 : Act := { key := "DLR 6/1995/A", title := "Decreto Legislativo Regional n.º 6/95/A - Diário da República n.º 99/1995, Série I-A de 1995-04-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "4", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "1", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "5", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "5", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "7", sub := "b", ctx := "decreto" }, { act := "DLR 6/1995/A", art := "7", sub := "f", ctx := "decreto" }, { act := "DLR 6/1995/A", art := "4", sub := "d", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "1", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "1", sub := "n2/c", ctx := "decreto" }, { act := "DLR 6/1995/A", art := "4", sub := "n1", ctx := "" }, { act := "DLR 6/1995/A", art := "15", sub := "", ctx := "" }, { act := "DLR 6/1995/A", art := "4", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "1", sub := "n3", ctx := "decreto" }, { act := "DLR 6/1995/A", art := "1", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-28", refs := [{ act := "DLR 6/1995/A", art := "1", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-28", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-28", refs := [] }
] }

/-- DLR 7/1995/A: Decreto Legislativo Regional n.º 7/95/A - Diário da República n.º 100/1995, Série I-A de 1995-04-29. -/
def a195343 : Act := { key := "DLR 7/1995/A", title := "Decreto Legislativo Regional n.º 7/95/A - Diário da República n.º 100/1995, Série I-A de 1995-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1995-04-29", refs := [] }
] }

/-- DLR 4/1995/M: Decreto Legislativo Regional n.º 4/95/M - Diário da República n.º 100/1995, Série I-A de 1995-04-29. -/
def a195345 : Act := { key := "DLR 4/1995/M", title := "Decreto Legislativo Regional n.º 4/95/M - Diário da República n.º 100/1995, Série I-A de 1995-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-29", refs := [] }
] }

/-- DLR 5/1995/M: Decreto Legislativo Regional n.º 5/95/M - Diário da República n.º 100/1995, Série I-A de 1995-04-29. -/
def a195346 : Act := { key := "DLR 5/1995/M", title := "Decreto Legislativo Regional n.º 5/95/M - Diário da República n.º 100/1995, Série I-A de 1995-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-29", refs := [] }
] }

/-- Decreto 11/1995: Decreto n.º 11/95 - Diário da República n.º 100/1995, Série I-A de 1995-04-29. -/
def a195347 : Act := { key := "Decreto 11/1995", title := "Decreto n.º 11/95 - Diário da República n.º 100/1995, Série I-A de 1995-04-29.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-29", refs := [{ act := "Decreto 11/1995", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto 11/1995", art := "12", sub := "n2", ctx := "decreto" }] }
] }

/-- DLR 3/1995/M: Decreto Legislativo Regional n.º 3/95/M - Diário da República n.º 100/1995, Série I-A de 1995-04-29. -/
def a195348 : Act := { key := "DLR 3/1995/M", title := "Decreto Legislativo Regional n.º 3/95/M - Diário da República n.º 100/1995, Série I-A de 1995-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-04-29", refs := [] }
] }

/-- DRR 10/1995/M: Decreto Regulamentar Regional n.º 10/95/M - Diário da República n.º 103/1995, Série I-B de 1995-05-04. -/
def a195377 : Act := { key := "DRR 10/1995/M", title := "Decreto Regulamentar Regional n.º 10/95/M - Diário da República n.º 103/1995, Série I-B de 1995-05-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-04", refs := [] }
] }

/-- RCM 43/1995: Resolução do Conselho de Ministros n.º 43/95 - Diário da República n.º 103/1995, Série I-B de 1995-05-04. -/
def a195379 : Act := { key := "RCM 43/1995", title := "Resolução do Conselho de Ministros n.º 43/95 - Diário da República n.º 103/1995, Série I-B de 1995-05-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "49", sub := "", ctx := "" }, { act := "RCM 43/1995", art := "52", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 448/1991", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "9", sub := "n3", ctx := "" }, { act := "RCM 43/1995", art := "9", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "9", sub := "n3", ctx := "" }, { act := "RCM 43/1995", art := "9", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 196/1989", art := "9", sub := "n2/a", ctx := "" }, { act := "DL 196/1989", art := "9", sub := "n2/i", ctx := "" }, { act := "RCM 43/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 448/1991", art := "36", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "28", sub := "n6/a", ctx := "decreto" }, { act := "RCM 43/1995", art := "28", sub := "n6/b", ctx := "decreto" }, { act := "RCM 43/1995", art := "28", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "28", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "28", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "28", sub := "n6/a", ctx := "" }, { act := "RCM 43/1995", art := "28", sub := "n6/b", ctx := "" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "29", sub := "n4", ctx := "" }, { act := "RCM 43/1995", art := "34", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "31", sub := "", ctx := "decreto" }, { act := "RCM 43/1995", art := "28", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "33", sub := "", ctx := "" }, { act := "RCM 43/1995", art := "32", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "39", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "43", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "31", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "29", sub := "", ctx := "decreto" }, { act := "RCM 43/1995", art := "30", sub := "", ctx := "decreto" }, { act := "RCM 43/1995", art := "35", sub := "", ctx := "decreto" }, { act := "RCM 43/1995", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "1", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "6", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "17", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 445/1991", art := "54", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 328/1986", art := "12", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 468/1971", art := "3", sub := "", ctx := "" }, { act := "DL 468/1971", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "1", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "1995-05-04", refs := [{ act := "RCM 43/1995", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "1995-05-04", refs := [] }
] }

/-- RCM 43-A/1995: Resolução do Conselho de Ministros n.º 43-A/95 - Diário da República n.º 103/1995, 1º Suplemento, Série I-B de 1995-05-04. -/
def a195381 : Act := { key := "RCM 43-A/1995", title := "Resolução do Conselho de Ministros n.º 43-A/95 - Diário da República n.º 103/1995, 1º Suplemento, Série I-B de 1995-05-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 44/1995", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-04", refs := [{ act := "DL 44/1995", art := "9", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-04", refs := [] }
] }

/-- Lei 12/1995: Lei n.º 12/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05. -/
def a195387 : Act := { key := "Lei 12/1995", title := "Lei n.º 12/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-05", refs := [] }
] }

/-- DL 87/1995: Decreto-Lei n.º 87/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05. -/
def a195393 : Act := { key := "DL 87/1995", title := "Decreto-Lei n.º 87/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-05-05", refs := [] }
] }

/-- Lei 14/1995: Lei n.º 14/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05. -/
def a195394 : Act := { key := "Lei 14/1995", title := "Lei n.º 14/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-05", refs := [{ act := "Lei 14/1995", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- DL 88/1995: Decreto-Lei n.º 88/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05. -/
def a195395 : Act := { key := "DL 88/1995", title := "Decreto-Lei n.º 88/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-05", refs := [] }
] }

/-- DLR 6/1995/M: Decreto Legislativo Regional n.º 6/95/M - Diário da República n.º 104/1995, Série I-A de 1995-05-05. -/
def a195396 : Act := { key := "DLR 6/1995/M", title := "Decreto Legislativo Regional n.º 6/95/M - Diário da República n.º 104/1995, Série I-A de 1995-05-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-05", refs := [{ act := "DL 9/1994", art := "10", sub := "n8", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-05", refs := [{ act := "DL 9/1994", art := "15", sub := "n1", ctx := "" }, { act := "DL 9/1994", art := "15", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-05", refs := [{ act := "DL 9/1994", art := "21", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-05", refs := [] }
] }

/-- Lei 13/1995: Lei n.º 13/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05. -/
def a195398 : Act := { key := "Lei 13/1995", title := "Lei n.º 13/95 - Diário da República n.º 104/1995, Série I-A de 1995-05-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-05", refs := [{ act := "Lei 13/1995", art := "17", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-05", refs := [] }
] }

/-- DLR 7/1995/M: Decreto Legislativo Regional n.º 7/95/M - Diário da República n.º 105/1995, Série I-A de 1995-05-06. -/
def a195401 : Act := { key := "DLR 7/1995/M", title := "Decreto Legislativo Regional n.º 7/95/M - Diário da República n.º 105/1995, Série I-A de 1995-05-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-06", refs := [{ act := "DL 491/1985", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-06", refs := [] }
] }

/-- DLR 8/1995/M: Decreto Legislativo Regional n.º 8/95/M - Diário da República n.º 105/1995, Série I-A de 1995-05-06. -/
def a195402 : Act := { key := "DLR 8/1995/M", title := "Decreto Legislativo Regional n.º 8/95/M - Diário da República n.º 105/1995, Série I-A de 1995-05-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-06", refs := [{ act := "DL 20/1995", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-06", refs := [] }
] }

/-- DRR 11/1995/M: Decreto Regulamentar Regional n.º 11/95/M - Diário da República n.º 106/1995, Série I-B de 1995-05-08. -/
def a195413 : Act := { key := "DRR 11/1995/M", title := "Decreto Regulamentar Regional n.º 11/95/M - Diário da República n.º 106/1995, Série I-B de 1995-05-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "31-A", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-08", refs := [{ act := "DRR 11/1995/M", art := "1", sub := "", ctx := "decreto" }, { act := "DRR 11/1995/M", art := "35", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-08", refs := [] }
] }

/-- RCM 45-A/1995: Resolução do Conselho de Ministros n.º 45-A/95 - Diário da República n.º 106/1995, 1º Suplemento, Série I-B de 1995-05-08. -/
def a195415 : Act := { key := "RCM 45-A/1995", title := "Resolução do Conselho de Ministros n.º 45-A/95 - Diário da República n.º 106/1995, 1º Suplemento, Série I-B de 1995-05-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-08", refs := [{ act := "Lei 11/1990", art := "13", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "1", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "18", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "4", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "18", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "42", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "17", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "40", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "7", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "8", sub := "n1", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "7", sub := "n1/a", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "10", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "9", sub := "n4", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "30", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "11", sub := "n1", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "21", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "3", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "3", sub := "n3", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "10", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "7", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "14", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "7", sub := "n1/a", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "18", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "18", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "21", sub := "n3", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "22", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "25", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "25", sub := "n1/c", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "27", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "27", sub := "n4", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "25", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "25", sub := "n1/c", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-05-08", refs := [{ act := "DL 68/1995", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "30", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-05-08", refs := [{ act := "DL 68/1995", art := "3", sub := "", ctx := "" }, { act := "RCM 45-A/1995", art := "25", sub := "n1", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "32", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-05-08", refs := [{ act := "DL 68/1995", art := "8", sub := "", ctx := "" }, { act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "30", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "34", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "9", sub := "n4", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "42", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "58", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "44", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "10", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "7", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "38", sub := "", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "7", sub := "n1/a", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "42", sub := "n4", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "42", sub := "n8", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "44", sub := "n3", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "45", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "52", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "48", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "3", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "48", sub := "n1/c", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "50", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "50", sub := "n4", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "48", sub := "n2", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "9", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "58", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "48", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-05-08", refs := [{ act := "DL 68/1995", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-05-08", refs := [{ act := "RCM 45-A/1995", art := "48", sub := "n1", ctx := "decreto" }, { act := "RCM 45-A/1995", art := "56", sub := "n2", ctx := "decreto" }, { act := "DL 68/1995", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-05-08", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-05-08", refs := [] }
] }

/-- DRR 10/1995/A: Decreto Regulamentar Regional n.º 10/95/A - Diário da República n.º 107/1995, Série I-B de 1995-05-09. -/
def a195420 : Act := { key := "DRR 10/1995/A", title := "Decreto Regulamentar Regional n.º 10/95/A - Diário da República n.º 107/1995, Série I-B de 1995-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-05-09", refs := [] }
] }

/-- DL 91/1995: Decreto-Lei n.º 91/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09. -/
def a195425 : Act := { key := "DL 91/1995", title := "Decreto-Lei n.º 91/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-09", refs := [{ act := "Lei 11/1990", art := "7", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-09", refs := [{ act := "Lei 11/1990", art := "6", sub := "n3", ctx := "" }, { act := "DL 91/1995", art := "8", sub := "n1", ctx := "decreto" }, { act := "DL 91/1995", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "15", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "6", sub := "n3", ctx := "decreto" }, { act := "Lei 11/1990", art := "12", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 91/1995", art := "7", sub := "n1/b", ctx := "decreto" }, { act := "DL 91/1995", art := "6", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "6", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "8", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-09", refs := [{ act := "Lei 11/1990", art := "14", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 91/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "3", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "4", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "5", sub := "", ctx := "decreto" }, { act := "DL 262/1986", art := "341", sub := "", ctx := "" }, { act := "DL 91/1995", art := "6", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "7", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "8", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "9", sub := "", ctx := "decreto" }, { act := "DL 262/1986", art := "379", sub := "n5", ctx := "" }, { act := "DL 91/1995", art := "10", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "12", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "5", sub := "", ctx := "" }, { act := "DL 91/1995", art := "13", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "14", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "15", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "16", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "17", sub := "", ctx := "decreto" }, { act := "DL 91/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-09", refs := [] }
] }

/-- DL 90/1995: Decreto-Lei n.º 90/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09. -/
def a195426 : Act := { key := "DL 90/1995", title := "Decreto-Lei n.º 90/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 90/1995", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 90/1995", art := "7", sub := "n2", ctx := "decreto" }, { act := "Lei 11/1990", art := "8", sub := "n3", ctx := "" }, { act := "Lei 11/1990", art := "8", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 90/1995", art := "11", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 90/1995", art := "7", sub := "n3", ctx := "decreto" }, { act := "Lei 11/1990", art := "12", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 90/1995", art := "7", sub := "n2", ctx := "decreto" }, { act := "DL 90/1995", art := "7", sub := "n3", ctx := "decreto" }, { act := "DL 90/1995", art := "8", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 90/1995", art := "7", sub := "n2", ctx := "decreto" }, { act := "DL 90/1995", art := "7", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 90/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "3", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "4", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "5", sub := "", ctx := "decreto" }, { act := "DL 262/1986", art := "341", sub := "", ctx := "" }, { act := "DL 90/1995", art := "6", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "7", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "8", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "9", sub := "", ctx := "decreto" }, { act := "DL 262/1986", art := "407", sub := "", ctx := "" }, { act := "DL 90/1995", art := "11", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "12", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "13", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "14", sub := "", ctx := "decreto" }, { act := "DL 90/1995", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-09", refs := [] }
] }

/-- DL 95/1995: Decreto-Lei n.º 95/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09. -/
def a195427 : Act := { key := "DL 95/1995", title := "Decreto-Lei n.º 95/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-05-09", refs := [] }
] }

/-- DL 92/1995: Decreto-Lei n.º 92/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09. -/
def a195428 : Act := { key := "DL 92/1995", title := "Decreto-Lei n.º 92/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-05-09", refs := [] }
] }

/-- DL 93/1995: Decreto-Lei n.º 93/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09. -/
def a195429 : Act := { key := "DL 93/1995", title := "Decreto-Lei n.º 93/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 93/1995", art := "13", sub := "", ctx := "decreto" }, { act := "DL 93/1995", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-09", refs := [{ act := "DL 93/1995", art := "16", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 94/1995: Decreto-Lei n.º 94/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09. -/
def a195430 : Act := { key := "DL 94/1995", title := "Decreto-Lei n.º 94/95 - Diário da República n.º 107/1995, Série I-A de 1995-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-05-09", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-05-09", refs := [] }
] }

/-- DL 97/1995: Decreto-Lei n.º 97/95 - Diário da República n.º 108/1995, Série I-A de 1995-05-10. -/
def a195434 : Act := { key := "DL 97/1995", title := "Decreto-Lei n.º 97/95 - Diário da República n.º 108/1995, Série I-A de 1995-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-05-10", refs := [] }
] }

/-- DL 96/1995: Decreto-Lei n.º 96/95 - Diário da República n.º 108/1995, Série I-A de 1995-05-10. -/
def a195437 : Act := { key := "DL 96/1995", title := "Decreto-Lei n.º 96/95 - Diário da República n.º 108/1995, Série I-A de 1995-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1995-05-10", refs := [] }
] }

/-- DRR 12/1995/M: Decreto Regulamentar Regional n.º 12/95/M - Diário da República n.º 108/1995, Série I-B de 1995-05-10. -/
def a195443 : Act := { key := "DRR 12/1995/M", title := "Decreto Regulamentar Regional n.º 12/95/M - Diário da República n.º 108/1995, Série I-B de 1995-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-10", refs := [] }
] }

/-- RCM 46/1995: Resolução do Conselho de Ministros n.º 46/95 - Diário da República n.º 109/1995, Série I-B de 1995-05-11. -/
def a195445 : Act := { key := "RCM 46/1995", title := "Resolução do Conselho de Ministros n.º 46/95 - Diário da República n.º 109/1995, Série I-B de 1995-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-11", refs := [{ act := "DL 93/1990", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "41", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "17", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "17", sub := "", ctx := "decreto" }, { act := "RCM 46/1995", art := "46", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "36", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "46", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "49", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "46", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "6", sub := "", ctx := "decreto" }, { act := "RCM 46/1995", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "68", sub := "n2", ctx := "" }, { act := "RCM 46/1995", art := "69", sub := "", ctx := "" }, { act := "RCM 46/1995", art := "70", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "68", sub := "n2", ctx := "decreto" }, { act := "RCM 46/1995", art := "69", sub := "", ctx := "decreto" }, { act := "RCM 46/1995", art := "70", sub := "", ctx := "decreto" }, { act := "RCM 46/1995", art := "74", sub := "n2", ctx := "" }, { act := "RCM 46/1995", art := "74", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1995-05-11", refs := [{ act := "RCM 46/1995", art := "60", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1995-05-11", refs := [] }
] }

/-- Aviso 100/1995: Aviso n.º 100/95 - Diário da República n.º 109/1995, Série I-A de 1995-05-11. -/
def a195446 : Act := { key := "Aviso 100/1995", title := "Aviso n.º 100/95 - Diário da República n.º 109/1995, Série I-A de 1995-05-11.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1995-05-11", refs := [{ act := "Aviso 100/1995", art := "2", sub := "", ctx := "" }, { act := "Aviso 100/1995", art := "5", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1995-05-11", refs := [] }
] }

/-- DRR 13/1995/M: Decreto Regulamentar Regional n.º 13/95/M - Diário da República n.º 109/1995, Série I-B de 1995-05-11. -/
def a195460 : Act := { key := "DRR 13/1995/M", title := "Decreto Regulamentar Regional n.º 13/95/M - Diário da República n.º 109/1995, Série I-B de 1995-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-11", refs := [] }
] }

/-- DRR 14/1995/M: Decreto Regulamentar Regional n.º 14/95/M - Diário da República n.º 109/1995, Série I-B de 1995-05-11. -/
def a195461 : Act := { key := "DRR 14/1995/M", title := "Decreto Regulamentar Regional n.º 14/95/M - Diário da República n.º 109/1995, Série I-B de 1995-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-11", refs := [] }
] }

/-- Portaria 441/1995: Portaria n.º 441/95 - Diário da República n.º 110/1995, Série I-B de 1995-05-12. -/
def a195479 : Act := { key := "Portaria 441/1995", title := "Portaria n.º 441/95 - Diário da República n.º 110/1995, Série I-B de 1995-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "60", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "61", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "63", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "65", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "66", status := .revoked, vigor := "1995-05-12", refs := [] },
    { ctx := "decreto", label := "67", status := .revoked, vigor := "1995-05-12", refs := [] }
] }

/-- Portaria 447/1995: Portaria n.º 447/95 - Diário da República n.º 110/1995, Série I-B de 1995-05-12. -/
def a195482 : Act := { key := "Portaria 447/1995", title := "Portaria n.º 447/95 - Diário da República n.º 110/1995, Série I-B de 1995-05-12.", articles := [
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-12", refs := [{ act := "Lei 46/1986", art := "13", sub := "n7", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-12", refs := [{ act := "DL 16/1994", art := "75", sub := "", ctx := "" }] }
] }

/-- Portaria 449/1995: Portaria n.º 449/95 - Diário da República n.º 110/1995, Série I-B de 1995-05-12. -/
def a195485 : Act := { key := "Portaria 449/1995", title := "Portaria n.º 449/95 - Diário da República n.º 110/1995, Série I-B de 1995-05-12.", articles := [
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-12", refs := [] }
] }

/-- Portaria 451/1995: Portaria n.º 451/95 - Diário da República n.º 111/1995, Série I-B de 1995-05-13. -/
def a195487 : Act := { key := "Portaria 451/1995", title := "Portaria n.º 451/95 - Diário da República n.º 111/1995, Série I-B de 1995-05-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-13", refs := [{ act := "Portaria 451/1995", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-13", refs := [{ act := "DL 13/1971", art := "8", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-13", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-13", refs := [] }
] }

/-- RCM 47/1995: Resolução do Conselho de Ministros n.º 47/95 - Diário da República n.º 114/1995, Série I-B de 1995-05-17. -/
def a195507 : Act := { key := "RCM 47/1995", title := "Resolução do Conselho de Ministros n.º 47/95 - Diário da República n.º 114/1995, Série I-B de 1995-05-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 118/1979", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 448/1991", art := "3", sub := "b", ctx := "" }, { act := "DL 448/1991", art := "4", sub := "", ctx := "" }, { act := "DL 172/1988", art := "2", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 38382/1951", art := "124", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "10", sub := "n4", ctx := "decreto" }, { act := "RCM 47/1995", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 47/1995", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "24", sub := "n2", ctx := "decreto" }, { act := "RCM 47/1995", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "30", sub := "n2", ctx := "decreto" }, { act := "RCM 47/1995", art := "31", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "9", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 448/1991", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 89/1990", art := "46", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "7", sub := "", ctx := "decreto" }, { act := "RCM 47/1995", art := "6", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 93/1990", art := "4", sub := "", ctx := "" }, { act := "RCM 47/1995", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "52", sub := "n3", ctx := "decreto" }, { act := "RCM 47/1995", art := "52", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 47/1995", art := "53", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-05-17", refs := [{ act := "RCM 47/1995", art := "19", sub := "", ctx := "decreto" }] }
] }

/-- DL 98/1995: Decreto-Lei n.º 98/95 - Diário da República n.º 114/1995, Série I-A de 1995-05-17. -/
def a195509 : Act := { key := "DL 98/1995", title := "Decreto-Lei n.º 98/95 - Diário da República n.º 114/1995, Série I-A de 1995-05-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-17", refs := [{ act := "DL 98/1995", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-17", refs := [] }
] }

/-- Decreto 12/1995: Decreto n.º 12/95 - Diário da República n.º 114/1995, Série I-A de 1995-05-17. -/
def a195513 : Act := { key := "Decreto 12/1995", title := "Decreto n.º 12/95 - Diário da República n.º 114/1995, Série I-A de 1995-05-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-05-17", refs := [{ act := "Decreto 12/1995", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 12/1995", art := "4", sub := "n2", ctx := "decreto" }, { act := "Decreto 12/1995", art := "7", sub := "n2", ctx := "decreto" }, { act := "Decreto 12/1995", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 12/1995", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 12/1995", art := "14", sub := "", ctx := "decreto" }, { act := "Decreto 12/1995", art := "13", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 467/1995: Portaria n.º 467/95 - Diário da República n.º 114/1995, Série I-B de 1995-05-17. -/
def a195514 : Act := { key := "Portaria 467/1995", title := "Portaria n.º 467/95 - Diário da República n.º 114/1995, Série I-B de 1995-05-17.", articles := [
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-05-17", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-05-17", refs := [] }
] }

/-- RCM 48/1995: Resolução do Conselho de Ministros n.º 48/95 - Diário da República n.º 115/1995, Série I-B de 1995-05-18. -/
def a195521 : Act := { key := "RCM 48/1995", title := "Resolução do Conselho de Ministros n.º 48/95 - Diário da República n.º 115/1995, Série I-B de 1995-05-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-18", refs := [{ act := "DL 211/1992", art := "18", sub := "n5", ctx := "" }, { act := "DL 69/1990", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "17", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "16", sub := "", ctx := "" }, { act := "RCM 48/1995", art := "19", sub := "", ctx := "" }, { act := "RCM 48/1995", art := "20", sub := "", ctx := "" }, { act := "RCM 48/1995", art := "21", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "17", sub := "n2", ctx := "" }, { act := "RCM 48/1995", art := "17", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "18", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "16", sub := "", ctx := "" }, { act := "RCM 48/1995", art := "17", sub := "n3", ctx := "" }, { act := "RCM 48/1995", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-05-18", refs := [{ act := "DL 448/1991", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "28", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 48/1995", art := "21", sub := "", ctx := "decreto" }, { act := "RCM 48/1995", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "17", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "32", sub := "n2", ctx := "" }, { act := "RCM 48/1995", art := "20", sub := "", ctx := "" }, { act := "RCM 48/1995", art := "32", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "33", sub := "n1", ctx := "decreto" }, { act := "RCM 48/1995", art := "17", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "20", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "44", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "50", sub := "", ctx := "" }, { act := "DL 448/1991", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-05-18", refs := [{ act := "RCM 48/1995", art := "44", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-05-18", refs := [] }
] }

/-- DR 9/1995: Decreto Regulamentar n.º 9/95 - Diário da República n.º 115/1995, Série I-B de 1995-05-18. -/
def a195526 : Act := { key := "DR 9/1995", title := "Decreto Regulamentar n.º 9/95 - Diário da República n.º 115/1995, Série I-B de 1995-05-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-18", refs := [] }
] }

/-- RCM 49/1995: Resolução do Conselho de Ministros n.º 49/95 - Diário da República n.º 116/1995, Série I-B de 1995-05-19. -/
def a195539 : Act := { key := "RCM 49/1995", title := "Resolução do Conselho de Ministros n.º 49/95 - Diário da República n.º 116/1995, Série I-B de 1995-05-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "6", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "17", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "18", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "19", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "20", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "6", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "17", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "18", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "19", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "20", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "35", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "7", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "39", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "38", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "39", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-05-19", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-05-19", refs := [{ act := "RCM 49/1995", art := "17", sub := "", ctx := "decreto" }, { act := "RCM 49/1995", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-05-19", refs := [] }
] }

end PtLaw.Acts