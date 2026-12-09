import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- RCM 11/1994: Resolução do Conselho de Ministros n.º 11/94 - Diário da República n.º 43/1994, Série I-B de 1994-02-21. -/
def a190670 : Act := { key := "RCM 11/1994", title := "Resolução do Conselho de Ministros n.º 11/94 - Diário da República n.º 43/1994, Série I-B de 1994-02-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-21", refs := [{ act := "DL 69/1990", art := "19", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-21", refs := [{ act := "DL 196/1989", art := "8", sub := "", ctx := "" }, { act := "DL 196/1989", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-21", refs := [{ act := "DL 213/1992", art := "4", sub := "n2", ctx := "" }, { act := "DL 93/1990", art := "6", sub := "a", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-21", refs := [{ act := "DL 13/1971", art := "8", sub := "n1/e", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-21", refs := [{ act := "DL 89/1990", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-21", refs := [{ act := "DL 89/1987", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1994-02-21", refs := [{ act := "RCM 11/1994", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1994-02-21", refs := [{ act := "RCM 11/1994", art := "40", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1994-02-21", refs := [{ act := "DR 55/1981", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1994-02-21", refs := [{ act := "RCM 11/1994", art := "49", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1994-02-21", refs := [{ act := "RCM 11/1994", art := "5", sub := "", ctx := "decreto" }, { act := "RCM 11/1994", art := "7", sub := "", ctx := "decreto" }] }
] }

/-- DRR 2/1994/M: Decreto Regulamentar Regional n.º 2/94/M - Diário da República n.º 43/1994, Série I-B de 1994-02-21. -/
def a190674 : Act := { key := "DRR 2/1994/M", title := "Decreto Regulamentar Regional n.º 2/94/M - Diário da República n.º 43/1994, Série I-B de 1994-02-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-21", refs := [] }
] }

/-- DL 47/1994: Decreto-Lei n.º 47/94 - Diário da República n.º 44/1994, Série I-A de 1994-02-22. -/
def a190675 : Act := { key := "DL 47/1994", title := "Decreto-Lei n.º 47/94 - Diário da República n.º 44/1994, Série I-A de 1994-02-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "52", sub := "n2/b", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 47/1994", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 47/1994", art := "11", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 47/1994", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 47/1994", art := "11", sub := "", ctx := "decreto" }, { act := "DL 47/1994", art := "12", sub := "", ctx := "decreto" }, { act := "DL 47/1994", art := "14", sub := "", ctx := "decreto" }, { act := "DL 47/1994", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 47/1994", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 47/1994", art := "11", sub := "", ctx := "decreto" }, { act := "DL 47/1994", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-22", refs := [] }
] }

/-- DL 45/1994: Decreto-Lei n.º 45/94 - Diário da República n.º 44/1994, Série I-A de 1994-02-22. -/
def a190676 : Act := { key := "DL 45/1994", title := "Decreto-Lei n.º 45/94 - Diário da República n.º 44/1994, Série I-A de 1994-02-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 45/1994", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-22", refs := [] }
] }

/-- DL 46/1994: Decreto-Lei n.º 46/94 - Diário da República n.º 44/1994, Série I-A de 1994-02-22. -/
def a190677 : Act := { key := "DL 46/1994", title := "Decreto-Lei n.º 46/94 - Diário da República n.º 44/1994, Série I-A de 1994-02-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 201/1992", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "n1", ctx := "decreto" }, { act := "DL 46/1994", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 46/1994", art := "9", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "29", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 46/1994", art := "12", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "36", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "12", sub := "n1/c", ctx := "decreto" }, { act := "DL 46/1994", art := "12", sub := "n1/d", ctx := "decreto" }, { act := "DL 269/1982", art := "9", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "45", sub := "n2", ctx := "decreto" }, { act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "45", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "55", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 46/1994", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "57", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "9", sub := "n3", ctx := "decreto" }, { act := "DL 46/1994", art := "9", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "75", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "78", sub := "n1", ctx := "decreto" }, { act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46/1994", art := "79", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "90", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "86", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1994-02-22", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 46/1994", art := "19", sub := "n4", ctx := "decreto" }, { act := "DL 46/1994", art := "86", sub := "n1/bb", ctx := "decreto" }] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1994-02-22", refs := [{ act := "DL 468/1971", art := "17", sub := "", ctx := "" }, { act := "DL 468/1971", art := "31", sub := "", ctx := "" }, { act := "DL 292/1980", art := "1", sub := "", ctx := "" }, { act := "DL 292/1980", art := "2", sub := "", ctx := "" }, { act := "DL 292/1980", art := "5", sub := "", ctx := "" }, { act := "DL 189/1988", art := "7", sub := "", ctx := "" }] }
] }

/-- DLR 2/1994/M: Decreto Legislativo Regional n.º 2/94/M - Diário da República n.º 45/1994, 1º Suplemento, Série I-A de 1994-02-23. -/
def a190678 : Act := { key := "DLR 2/1994/M", title := "Decreto Legislativo Regional n.º 2/94/M - Diário da República n.º 45/1994, 1º Suplemento, Série I-A de 1994-02-23.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-23", refs := [] }
] }

/-- Portaria 116/1994: Portaria n.º 116/94 - Diário da República n.º 45/1994, Série I-B de 1994-02-23. -/
def a190688 : Act := { key := "Portaria 116/1994", title := "Portaria n.º 116/94 - Diário da República n.º 45/1994, Série I-B de 1994-02-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-23", refs := [] }
] }

/-- DRR 3/1994/A: Decreto Regulamentar Regional n.º 3/94/A - Diário da República n.º 46/1994, Série I-B de 1994-02-24. -/
def a190696 : Act := { key := "DRR 3/1994/A", title := "Decreto Regulamentar Regional n.º 3/94/A - Diário da República n.º 46/1994, Série I-B de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [] }
] }

/-- DR 5/1994: Decreto Regulamentar n.º 5/94 - Diário da República n.º 46/1994, Série I-B de 1994-02-24. -/
def a190697 : Act := { key := "DR 5/1994", title := "Decreto Regulamentar n.º 5/94 - Diário da República n.º 46/1994, Série I-B de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [{ act := "DR 5/1994", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-24", refs := [{ act := "DR 5/1994", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-24", refs := [{ act := "DR 5/1994", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-24", refs := [{ act := "DR 5/1994", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-24", refs := [{ act := "DR 5/1994", art := "10", sub := "", ctx := "decreto" }, { act := "DR 5/1994", art := "11", sub := "", ctx := "decreto" }] }
] }

/-- DL 50/1994: Decreto-Lei n.º 50/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190703 : Act := { key := "DL 50/1994", title := "Decreto-Lei n.º 50/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-24", refs := [{ act := "DL 50/1994", art := "8", sub := "n2", ctx := "decreto" }] }
] }

/-- DL 49/1994: Decreto-Lei n.º 49/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190704 : Act := { key := "DL 49/1994", title := "Decreto-Lei n.º 49/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DL 51/1994: Decreto-Lei n.º 51/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190705 : Act := { key := "DL 51/1994", title := "Decreto-Lei n.º 51/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-24", refs := [] }
] }

/-- DL 52/1994: Decreto-Lei n.º 52/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190706 : Act := { key := "DL 52/1994", title := "Decreto-Lei n.º 52/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-24", refs := [] }
] }

/-- DL 54/1994: Decreto-Lei n.º 54/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190707 : Act := { key := "DL 54/1994", title := "Decreto-Lei n.º 54/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DL 53/1994: Decreto-Lei n.º 53/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190708 : Act := { key := "DL 53/1994", title := "Decreto-Lei n.º 53/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DL 55/1994: Decreto-Lei n.º 55/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190709 : Act := { key := "DL 55/1994", title := "Decreto-Lei n.º 55/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-24", refs := [] }
] }

/-- DL 56/1994: Decreto-Lei n.º 56/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190710 : Act := { key := "DL 56/1994", title := "Decreto-Lei n.º 56/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DL 57/1994: Decreto-Lei n.º 57/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190711 : Act := { key := "DL 57/1994", title := "Decreto-Lei n.º 57/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DL 58/1994: Decreto-Lei n.º 58/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190712 : Act := { key := "DL 58/1994", title := "Decreto-Lei n.º 58/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DL 60/1994: Decreto-Lei n.º 60/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190713 : Act := { key := "DL 60/1994", title := "Decreto-Lei n.º 60/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DL 59/1994: Decreto-Lei n.º 59/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190714 : Act := { key := "DL 59/1994", title := "Decreto-Lei n.º 59/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- Decreto 9/1994: Decreto n.º 9/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190717 : Act := { key := "Decreto 9/1994", title := "Decreto n.º 9/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-24", refs := [{ act := "Decreto 9/1994", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-24", refs := [] }
] }

/-- DL 48/1994: Decreto-Lei n.º 48/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24. -/
def a190718 : Act := { key := "DL 48/1994", title := "Decreto-Lei n.º 48/94 - Diário da República n.º 46/1994, Série I-A de 1994-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1994-02-24", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1994-02-24", refs := [] }
] }

/-- DR 6/1994: Decreto Regulamentar n.º 6/94 - Diário da República n.º 47/1994, Série I-B de 1994-02-25. -/
def a190726 : Act := { key := "DR 6/1994", title := "Decreto Regulamentar n.º 6/94 - Diário da República n.º 47/1994, Série I-B de 1994-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 6/1994", art := "1", sub := "", ctx := "decreto" }, { act := "DR 6/1994", art := "2", sub := "", ctx := "decreto" }, { act := "DL 8/1987", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 6/1994", art := "9", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 6/1994", art := "10", sub := "a", ctx := "" }, { act := "DR 6/1994", art := "10", sub := "e", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 6/1994", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 6/1994", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 6/1994", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 6/1994", art := "29", sub := "", ctx := "decreto" }, { act := "DR 6/1994", art := "44", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1994-02-25", refs := [] }
] }

/-- RCM 12/1994: Resolução do Conselho de Ministros n.º 12/94 - Diário da República n.º 47/1994, Série I-B de 1994-02-25. -/
def a190727 : Act := { key := "RCM 12/1994", title := "Resolução do Conselho de Ministros n.º 12/94 - Diário da República n.º 47/1994, Série I-B de 1994-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "2", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 93/1990", art := "4", sub := "", ctx := "" }, { act := "DL 93/1990", art := "3", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 196/1989", art := "8", sub := "", ctx := "" }, { act := "DL 196/1989", art := "8", sub := "n1", ctx := "" }, { act := "DL 196/1989", art := "9", sub := "n2/c", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 1/1992", art := "29", sub := "", ctx := "" }, { act := "DR 1/1992", art := "91", sub := "", ctx := "" }, { act := "DR 1/1992", art := "92", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 13/1971", art := "7", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 143/1982", art := "22", sub := "", ctx := "" }, { act := "DL 143/1982", art := "23", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "5", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "35", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "35", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "38", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "41", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "41", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "86", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "31", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "75", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "41", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "41", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 196/1989", art := "9", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DR 55/1981", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "41", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 190/1989", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "64", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "61", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "39", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "40", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "41", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "51", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "73", sub := "", ctx := "decreto" }, { act := "DL 448/1991", art := "16", sub := "n5", ctx := "" }, { act := "DL 448/1991", art := "16", sub := "n1", ctx := "" }, { act := "DL 448/1991", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1994-02-25", refs := [{ act := "RCM 12/1994", art := "75", sub := "b", ctx := "decreto" }, { act := "RCM 12/1994", art := "77", sub := "", ctx := "decreto" }, { act := "RCM 12/1994", art := "76", sub := "n3/b", ctx := "decreto" }, { act := "RCM 12/1994", art := "76", sub := "n3/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 352/1990", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1994-02-25", refs := [{ act := "DL 69/1990", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1994-02-25", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1994-02-25", refs := [] }
] }

/-- DL 61/1994: Decreto-Lei n.º 61/94 - Diário da República n.º 48/1994, Série I-A de 1994-02-26. -/
def a190728 : Act := { key := "DL 61/1994", title := "Decreto-Lei n.º 61/94 - Diário da República n.º 48/1994, Série I-A de 1994-02-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-26", refs := [{ act := "DL 353-A/1989", art := "37", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-26", refs := [{ act := "DL 265/1988", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-26", refs := [{ act := "DL 254/1992", art := "13", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-26", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-26", refs := [{ act := "DL 21/1983", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-02-26", refs := [] }
] }

/-- DL 62/1994: Decreto-Lei n.º 62/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28. -/
def a190731 : Act := { key := "DL 62/1994", title := "Decreto-Lei n.º 62/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-28", refs := [] }
] }

/-- DL 63/1994: Decreto-Lei n.º 63/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28. -/
def a190732 : Act := { key := "DL 63/1994", title := "Decreto-Lei n.º 63/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-28", refs := [] }
] }

/-- DL 64/1994: Decreto-Lei n.º 64/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28. -/
def a190733 : Act := { key := "DL 64/1994", title := "Decreto-Lei n.º 64/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-02-28", refs := [] }
] }

/-- DL 66/1994: Decreto-Lei n.º 66/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28. -/
def a190734 : Act := { key := "DL 66/1994", title := "Decreto-Lei n.º 66/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-02-28", refs := [] }
] }

/-- DL 65/1994: Decreto-Lei n.º 65/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28. -/
def a190735 : Act := { key := "DL 65/1994", title := "Decreto-Lei n.º 65/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1994-02-28", refs := [] }
] }

/-- Lei 3/1994: Lei n.º 3/94 - Diário da República n.º 49/1994, 1º Suplemento, Série I-A de 1994-02-28. -/
def a190739 : Act := { key := "Lei 3/1994", title := "Lei n.º 3/94 - Diário da República n.º 49/1994, 1º Suplemento, Série I-A de 1994-02-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-02-28", refs := [{ act := "Lei 3/1994", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-02-28", refs := [{ act := "Lei 3/1994", art := "31", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "20-A", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "22-A", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "53-A", status := .inForce, vigor := "1994-02-28", refs := [{ act := "Lei 3/1994", art := "20-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "53-B", status := .inForce, vigor := "1994-02-28", refs := [{ act := "Lei 3/1994", art := "20", sub := "n9", ctx := "decreto" }] },
    { ctx := "decreto", label := "75-B", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "75-C", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "75-D", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-02-28", refs := [] }
] }

/-- DL 67/1994: Decreto-Lei n.º 67/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28. -/
def a190740 : Act := { key := "DL 67/1994", title := "Decreto-Lei n.º 67/94 - Diário da República n.º 49/1994, Série I-A de 1994-02-28.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "5", sub := "n14", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "15", sub := "n1/b", ctx := "decreto" }, { act := "DL 67/1994", art := "15", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "19", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "22", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "24", sub := "n2", ctx := "decreto" }, { act := "DL 67/1994", art := "24", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "25", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "42", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "48", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1994-02-28", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1994-02-28", refs := [{ act := "DL 67/1994", art := "51", sub := "n8", ctx := "decreto" }] }
] }

/-- Portaria 126/1994: Portaria n.º 126/94 - Diário da República n.º 50/1994, Série I-B de 1994-03-01. -/
def a190745 : Act := { key := "Portaria 126/1994", title := "Portaria n.º 126/94 - Diário da República n.º 50/1994, Série I-B de 1994-03-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-01", refs := [{ act := "DL 219/1992", art := "4", sub := "n5", ctx := "" }, { act := "DL 219/1992", art := "6", sub := "", ctx := "" }, { act := "DL 219/1992", art := "7", sub := "", ctx := "" }, { act := "DL 219/1992", art := "11", sub := "n2", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n6/c", ctx := "" }, { act := "DL 219/1992", art := "10", sub := "n1/c", ctx := "" }, { act := "DL 219/1992", art := "10", sub := "n1/b", ctx := "" }, { act := "DL 219/1992", art := "14", sub := "n2", ctx := "" }, { act := "DL 219/1992", art := "14", sub := "n4", ctx := "" }, { act := "DL 219/1992", art := "15", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-01", refs := [{ act := "Portaria 126/1994", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-01", refs := [{ act := "Portaria 126/1994", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-01", refs := [{ act := "Portaria 126/1994", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-01", refs := [{ act := "DL 219/1992", art := "20", sub := "", ctx := "" }, { act := "DL 219/1992", art := "14", sub := "n2", ctx := "" }, { act := "DL 219/1992", art := "14", sub := "n4", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n5", ctx := "" }, { act := "DL 219/1992", art := "10", sub := "n1/b", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n7", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-01", refs := [{ act := "DL 219/1992", art := "19", sub := "n2", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n6", ctx := "" }, { act := "DL 219/1992", art := "10", sub := "n1/b", ctx := "" }, { act := "DL 219/1992", art := "7", sub := "", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n6/c", ctx := "" }, { act := "DL 219/1992", art := "10", sub := "n1/c", ctx := "" }, { act := "DL 219/1992", art := "17", sub := "n5", ctx := "" }, { act := "DL 219/1992", art := "19", sub := "n3", ctx := "" }, { act := "Portaria 126/1994", art := "2", sub := "n1/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-03-01", refs := [] }
] }

/-- Portaria 129-A/1994: Portaria n.º 129-A/94 - Diário da República n.º 52/1994, 1º Suplemento, Série I-B de 1994-03-03. -/
def a190755 : Act := { key := "Portaria 129-A/1994", title := "Portaria n.º 129-A/94 - Diário da República n.º 52/1994, 1º Suplemento, Série I-B de 1994-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-03", refs := [{ act := "DL 189/1992", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-03", refs := [{ act := "DL 189/1992", art := "27", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-03", refs := [{ act := "Portaria 129-A/1994", art := "11", sub := "n4/a", ctx := "decreto" }, { act := "Portaria 129-A/1994", art := "11", sub := "n4/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-03-03", refs := [{ act := "DL 35/1990", art := "5", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1994-03-03", refs := [] }
] }

/-- DL 68/1994: Decreto-Lei n.º 68/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03. -/
def a190756 : Act := { key := "DL 68/1994", title := "Decreto-Lei n.º 68/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-03-03", refs := [] }
] }

/-- DL 69/1994: Decreto-Lei n.º 69/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03. -/
def a190759 : Act := { key := "DL 69/1994", title := "Decreto-Lei n.º 69/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-03-03", refs := [] }
] }

/-- DL 70/1994: Decreto-Lei n.º 70/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03. -/
def a190760 : Act := { key := "DL 70/1994", title := "Decreto-Lei n.º 70/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-03", refs := [] }
] }

/-- DL 71/1994: Decreto-Lei n.º 71/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03. -/
def a190761 : Act := { key := "DL 71/1994", title := "Decreto-Lei n.º 71/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-03", refs := [{ act := "DL 155/1992", art := "49", sub := "", ctx := "" }, { act := "DL 155/1992", art := "50", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-03-03", refs := [{ act := "DL 187/1988", art := "22", sub := "", ctx := "" }, { act := "DL 187/1988", art := "25", sub := "", ctx := "" }, { act := "DL 187/1988", art := "25", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-03-03", refs := [{ act := "DL 71/1994", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-03-03", refs := [] }
] }

/-- DL 72/1994: Decreto-Lei n.º 72/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03. -/
def a190762 : Act := { key := "DL 72/1994", title := "Decreto-Lei n.º 72/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-03", refs := [] }
] }

/-- DL 73/1994: Decreto-Lei n.º 73/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03. -/
def a190763 : Act := { key := "DL 73/1994", title := "Decreto-Lei n.º 73/94 - Diário da República n.º 52/1994, Série I-A de 1994-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-03", refs := [] }
] }

/-- DLR 3/1994/M: DECRETO LEGISLATIVO REGIONAL n.º 3/94/M - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº 52, de 03.03.1994, Pág. 991 -/
def a190764 : Act := { key := "DLR 3/1994/M", title := "DECRETO LEGISLATIVO REGIONAL n.º 3/94/M - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº 52, de 03.03.1994, Pág. 991", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-03", refs := [{ act := "Lei 8/1993", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-03", refs := [{ act := "Lei 8/1993", art := "4", sub := "", ctx := "" }, { act := "Lei 8/1993", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-03", refs := [] }
] }

/-- DLR 5/1994/A: Decreto Legislativo Regional n.º 5/94/A - Diário da República n.º 53/1994, 1º Suplemento, Série I-A de 1994-03-04. -/
def a190790 : Act := { key := "DLR 5/1994/A", title := "Decreto Legislativo Regional n.º 5/94/A - Diário da República n.º 53/1994, 1º Suplemento, Série I-A de 1994-03-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1994-03-04", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1994-03-04", refs := [] }
] }

/-- DL 74/1994: Decreto-Lei n.º 74/94 - Diário da República n.º 54/1994, Série I-A de 1994-03-05. -/
def a190793 : Act := { key := "DL 74/1994", title := "Decreto-Lei n.º 74/94 - Diário da República n.º 54/1994, Série I-A de 1994-03-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-05", refs := [{ act := "DL 74/1994", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-03-05", refs := [{ act := "DL 74/1994", art := "20", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-03-05", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-03-05", refs := [] }
] }

/-- RAR 11/1994: Resolução da Assembleia da República n.º 11/94 - Diário da República n.º 55/1994, Série I-A de 1994-03-07. -/
def a190797 : Act := { key := "RAR 11/1994", title := "Resolução da Assembleia da República n.º 11/94 - Diário da República n.º 55/1994, Série I-A de 1994-03-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-07", refs := [{ act := "RAR 11/1994", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-07", refs := [{ act := "RAR 11/1994", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-07", refs := [{ act := "RAR 11/1994", art := "48", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-07", refs := [{ act := "RAR 11/1994", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-07", refs := [{ act := "RAR 11/1994", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-07", refs := [{ act := "RAR 11/1994", art := "7", sub := "", ctx := "decreto" }] }
] }

/-- DL 75/1994: Decreto-Lei n.º 75/94 - Diário da República n.º 55/1994, Série I-A de 1994-03-07. -/
def a190799 : Act := { key := "DL 75/1994", title := "Decreto-Lei n.º 75/94 - Diário da República n.º 55/1994, Série I-A de 1994-03-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-07", refs := [] }
] }

/-- DL 76/1994: Decreto-Lei n.º 76/94 - Diário da República n.º 55/1994, Série I-A de 1994-03-07. -/
def a190808 : Act := { key := "DL 76/1994", title := "Decreto-Lei n.º 76/94 - Diário da República n.º 55/1994, Série I-A de 1994-03-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-07", refs := [{ act := "DL 187/1988", art := "22", sub := "", ctx := "" }, { act := "DL 187/1988", art := "25", sub := "n1", ctx := "" }, { act := "DL 76/1994", art := "3", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 138/1994: Portaria n.º 138/94 - Diário da República n.º 56/1994, Série I-B de 1994-03-08. -/
def a190811 : Act := { key := "Portaria 138/1994", title := "Portaria n.º 138/94 - Diário da República n.º 56/1994, Série I-B de 1994-03-08.", articles := [
    { ctx := "decreto", label := "1-O", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-08", refs := [] }
] }

/-- DRR 3/1994/M: Decreto Regulamentar Regional n.º 3/94/M - Diário da República n.º 56/1994, Série I-B de 1994-03-08. -/
def a190817 : Act := { key := "DRR 3/1994/M", title := "Decreto Regulamentar Regional n.º 3/94/M - Diário da República n.º 56/1994, Série I-B de 1994-03-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1994-03-08", refs := [{ act := "DRR 3/1994/M", art := "4", sub := "a", ctx := "decreto" }, { act := "DRR 3/1994/M", art := "4", sub := "h", ctx := "decreto" }] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1994-03-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-08", refs := [] }
] }

/-- Lei 4/1994: Lei n.º 4/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09. -/
def a190824 : Act := { key := "Lei 4/1994", title := "Lei n.º 4/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-09", refs := [{ act := "Lei 4/1994", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-09", refs := [] }
] }

/-- DL 78/1994: Decreto-Lei n.º 78/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09. -/
def a190826 : Act := { key := "DL 78/1994", title := "Decreto-Lei n.º 78/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-03-09", refs := [] }
] }

/-- DL 79/1994: Decreto-Lei n.º 79/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09. -/
def a190827 : Act := { key := "DL 79/1994", title := "Decreto-Lei n.º 79/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 69-A/1987", art := "1", sub := "n1", ctx := "" }, { act := "DL 69-A/1987", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-09", refs := [] }
] }

/-- DL 80/1994: Decreto-Lei n.º 80/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09. -/
def a190828 : Act := { key := "DL 80/1994", title := "Decreto-Lei n.º 80/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-09", refs := [] }
] }

/-- DL 77/1994: Decreto-Lei n.º 77/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09. -/
def a190829 : Act := { key := "DL 77/1994", title := "Decreto-Lei n.º 77/94 - Diário da República n.º 57/1994, Série I-A de 1994-03-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 155/1992", art := "56", sub := "", ctx := "" }, { act := "DL 155/1992", art := "57", sub := "", ctx := "" }, { act := "DL 155/1992", art := "57", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 77/1994", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 77/1994", art := "2", sub := "n1", ctx := "" }, { act := "DL 324/1980", art := "6", sub := "", ctx := "" }, { act := "DL 155/1992", art := "37", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 77/1994", art := "13", sub := "n9", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 459/1982", art := "4", sub := "n9", ctx := "" }, { act := "DL 46/1984", art := "4", sub := "a", ctx := "" }, { act := "Lei 108/1988", art := "10", sub := "n2/h", ctx := "" }, { act := "Lei 54/1990", art := "14", sub := "n2/i", ctx := "" }, { act := "Lei 2/1992", art := "2", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 184/1989", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 58/1990", art := "19", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 100-A/1987", art := "18", sub := "", ctx := "" }, { act := "DL 100-A/1987", art := "19", sub := "", ctx := "" }, { act := "DL 439-A/1977", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 28/1988", art := "9", sub := "", ctx := "" }, { act := "DL 28/1988", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 43/1989", art := "23", sub := "n3", ctx := "" }, { act := "DL 43/1989", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 363/1991", art := "5", sub := "", ctx := "" }, { act := "DL 363/1991", art := "4", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 131/1993", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1994-03-09", refs := [{ act := "DL 297/1987", art := "1", sub := "", ctx := "" }, { act := "DL 297/1987", art := "5", sub := "", ctx := "" }, { act := "DL 427/1989", art := "21", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1994-03-09", refs := [{ act := "Lei 86/1989", art := "13", sub := "n3", ctx := "" }, { act := "DL 263/1990", art := "1", sub := "", ctx := "" }, { act := "DL 263/1990", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1994-03-09", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1994-03-09", refs := [] }
] }

/-- DL 81/1994: Decreto-Lei n.º 81/94 - Diário da República n.º 58/1994, Série I-A de 1994-03-10. -/
def a190830 : Act := { key := "DL 81/1994", title := "Decreto-Lei n.º 81/94 - Diário da República n.º 58/1994, Série I-A de 1994-03-10.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1994-03-10", refs := [] }
] }

/-- Decreto 10/1994: Decreto n.º 10/94 - Diário da República n.º 58/1994, Série I-A de 1994-03-10. -/
def a190842 : Act := { key := "Decreto 10/1994", title := "Decreto n.º 10/94 - Diário da República n.º 58/1994, Série I-A de 1994-03-10.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1994-03-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-10", refs := [{ act := "Decreto 10/1994", art := "15", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "21", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "28", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "33", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "38", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "43", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "48", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "25", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "47", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "49", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "50", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "51", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "56", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "61", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "57", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "62", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "71", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "76", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "72", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "77", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "52", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "82", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "66", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "73", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "78", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "65", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "70", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "67", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "68", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "75", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "69", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "74", sub := "", ctx := "decreto" }, { act := "Decreto 10/1994", art := "79", sub := "", ctx := "decreto" }] }
] }

/-- DR 9/1994: Decreto Regulamentar n.º 9/94 - Diário da República n.º 59/1994, Série I-B de 1994-03-11. -/
def a190851 : Act := { key := "DR 9/1994", title := "Decreto Regulamentar n.º 9/94 - Diário da República n.º 59/1994, Série I-B de 1994-03-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "1", sub := "", ctx := "decreto" }, { act := "DR 9/1994", art := "2", sub := "", ctx := "decreto" }, { act := "DR 9/1994", art := "3", sub := "", ctx := "decreto" }, { act := "DR 9/1994", art := "4", sub := "", ctx := "decreto" }, { act := "DR 9/1994", art := "5", sub := "", ctx := "decreto" }, { act := "DR 9/1994", art := "3", sub := "b", ctx := "decreto" }, { act := "DR 9/1994", art := "3", sub := "c", ctx := "decreto" }, { act := "DR 9/1994", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DL 445/1991", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1994-03-11", refs := [{ act := "DR 9/1994", art := "15", sub := "n1/a", ctx := "decreto" }, { act := "DR 9/1994", art := "21", sub := "n4", ctx := "decreto" }, { act := "DR 9/1994", art := "21", sub := "n5", ctx := "decreto" }, { act := "DR 9/1994", art := "21", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1994-03-11", refs := [] }
] }

/-- DR 7/1994: Decreto Regulamentar n.º 7/94 - Diário da República n.º 59/1994, Série I-B de 1994-03-11. -/
def a190852 : Act := { key := "DR 7/1994", title := "Decreto Regulamentar n.º 7/94 - Diário da República n.º 59/1994, Série I-B de 1994-03-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1994-03-11", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1994-03-11", refs := [] }
] }

/-- DN 131/1994: Despacho Normativo n.º 131/94 - Diário da República n.º 59/1994, Série I-B de 1994-03-11. -/
def a190854 : Act := { key := "DN 131/1994", title := "Despacho Normativo n.º 131/94 - Diário da República n.º 59/1994, Série I-B de 1994-03-11.", articles := [
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1994-03-11", refs := [] }
] }

/-- DR 10/1994: Decreto Regulamentar n.º 10/94 - Diário da República n.º 60/1994, Série I-B de 1994-03-12. -/
def a190863 : Act := { key := "DR 10/1994", title := "Decreto Regulamentar n.º 10/94 - Diário da República n.º 60/1994, Série I-B de 1994-03-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1994-03-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1994-03-12", refs := [] }
] }

end PtLaw.Acts