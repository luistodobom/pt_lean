import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Lei 15/1998: Lei n.º 15/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26. -/
def a205949 : Act := { key := "Lei 15/1998", title := "Lei n.º 15/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "3", sub := "", ctx := "decreto" }, { act := "Lei 15/1998", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "11", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 34/1994", art := "4", sub := "", ctx := "" }, { act := "Lei 15/1998", art := "18", sub := "", ctx := "decreto" }, { act := "Lei 15/1998", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "25", sub := "", ctx := "decreto" }, { act := "Lei 15/1998", art := "4", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "14", sub := "n1", ctx := "decreto" }, { act := "Lei 15/1998", art := "18", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "36", sub := "a", ctx := "decreto" }, { act := "Lei 15/1998", art := "36", sub := "g", ctx := "decreto" }, { act := "Lei 15/1998", art := "36", sub := "i", ctx := "decreto" }, { act := "Lei 15/1998", art := "36", sub := "j", ctx := "decreto" }, { act := "Lei 15/1998", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "37", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "37", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1998-03-26", refs := [{ act := "DL 59/1993", art := "81", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "39", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "11", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1998-03-26", refs := [{ act := "Lei 15/1998", art := "50", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1998-03-26", refs := [] }
] }

/-- DL 69/1998: Decreto-Lei n.º 69/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26. -/
def a205950 : Act := { key := "DL 69/1998", title := "Decreto-Lei n.º 69/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-03-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-03-26", refs := [] }
] }

/-- DL 70/1998: Decreto-Lei n.º 70/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26. -/
def a205951 : Act := { key := "DL 70/1998", title := "Decreto-Lei n.º 70/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1998-03-26", refs := [] }
] }

/-- DL 72/1998: Decreto-Lei n.º 72/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26. -/
def a205952 : Act := { key := "DL 72/1998", title := "Decreto-Lei n.º 72/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "1998-03-26", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "1998-03-26", refs := [] }
] }

/-- DL 73/1998: Decreto-Lei n.º 73/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26. -/
def a205953 : Act := { key := "DL 73/1998", title := "Decreto-Lei n.º 73/98 - Diário da República n.º 72/1998, Série I-A de 1998-03-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1998-03-26", refs := [] }
] }

/-- DL 75/1998: Decreto-Lei n.º 75/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27. -/
def a205987 : Act := { key := "DL 75/1998", title := "Decreto-Lei n.º 75/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-03-27", refs := [] }
] }

/-- DL 76/1998: Decreto-Lei n.º 76/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27. -/
def a205988 : Act := { key := "DL 76/1998", title := "Decreto-Lei n.º 76/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-03-27", refs := [] }
] }

/-- DL 77/1998: Decreto-Lei n.º 77/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27. -/
def a205989 : Act := { key := "DL 77/1998", title := "Decreto-Lei n.º 77/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-03-27", refs := [] }
] }

/-- DL 78/1998: Decreto-Lei n.º 78/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27. -/
def a205990 : Act := { key := "DL 78/1998", title := "Decreto-Lei n.º 78/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1998-03-27", refs := [] }
] }

/-- DL 74/1998: Decreto-Lei n.º 74/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27. -/
def a205992 : Act := { key := "DL 74/1998", title := "Decreto-Lei n.º 74/98 - Diário da República n.º 73/1998, Série I-A de 1998-03-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-03-27", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-03-27", refs := [] }
] }

/-- DR 4/1998: Decreto Regulamentar n.º 4/98 - Diário da República n.º 75/1998, Série I-B de 1998-03-30. -/
def a206002 : Act := { key := "DR 4/1998", title := "Decreto Regulamentar n.º 4/98 - Diário da República n.º 75/1998, Série I-B de 1998-03-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-03-30", refs := [] }
] }

/-- Portaria 209-B/1998: Portaria n.º 209-B/98 - Diário da República n.º 75/1998, 1º Suplemento, Série I-B de 1998-03-30. -/
def a206003 : Act := { key := "Portaria 209-B/1998", title := "Portaria n.º 209-B/98 - Diário da República n.º 75/1998, 1º Suplemento, Série I-B de 1998-03-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Lei 12/1991", art := "9", sub := "", ctx := "" }, { act := "Lei 12/1991", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-03-30", refs := [{ act := "DL 131/1995", art := "138", sub := "", ctx := "" }, { act := "DL 131/1995", art := "145", sub := "", ctx := "" }, { act := "DL 131/1995", art := "141", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "28", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "27", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1998-03-30", refs := [{ act := "DL 207/1995", art := "64", sub := "n1", ctx := "" }, { act := "DL 207/1995", art := "64", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "36", sub := "", ctx := "decreto" }, { act := "Portaria 209-B/1998", art := "37", sub := "n1", ctx := "decreto" }, { act := "Portaria 209-B/1998", art := "37", sub := "", ctx := "decreto" }, { act := "Portaria 209-B/1998", art := "38", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1998-03-30", refs := [{ act := "DL 47344/1966", art := "268", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "47", sub := "", ctx := "decreto" }, { act := "Portaria 209-B/1998", art := "52", sub := "", ctx := "decreto" }, { act := "Portaria 209-B/1998", art := "54", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "47", sub := "", ctx := "decreto" }, { act := "Portaria 209-B/1998", art := "48", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1998-03-30", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1998-03-30", refs := [{ act := "Portaria 209-B/1998", art := "89", sub := "n2", ctx := "decreto" }] }
] }

/-- DL 79/1998: Decreto-Lei n.º 79/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02. -/
def a206014 : Act := { key := "DL 79/1998", title := "Decreto-Lei n.º 79/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-02", refs := [{ act := "DL 262/1986", art := "171", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-02", refs := [] }
] }

/-- DL 80/1998: Decreto-Lei n.º 80/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02. -/
def a206015 : Act := { key := "DL 80/1998", title := "Decreto-Lei n.º 80/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-02", refs := [] }
] }

/-- DL 81/1998: Decreto-Lei n.º 81/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02. -/
def a206016 : Act := { key := "DL 81/1998", title := "Decreto-Lei n.º 81/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-02", refs := [] }
] }

/-- DL 82/1998: Decreto-Lei n.º 82/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02. -/
def a206017 : Act := { key := "DL 82/1998", title := "Decreto-Lei n.º 82/98 - Diário da República n.º 78/1998, Série I-A de 1998-04-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-02", refs := [{ act := "DL 262/1986", art := "171", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-02", refs := [] }
] }

/-- DL 83/1998: Decreto-Lei n.º 83/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03. -/
def a206038 : Act := { key := "DL 83/1998", title := "Decreto-Lei n.º 83/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1998-04-03", refs := [] }
] }

/-- DL 85/1998: Decreto-Lei n.º 85/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03. -/
def a206039 : Act := { key := "DL 85/1998", title := "Decreto-Lei n.º 85/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1998-04-03", refs := [] }
] }

/-- DL 84/1998: Decreto-Lei n.º 84/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03. -/
def a206040 : Act := { key := "DL 84/1998", title := "Decreto-Lei n.º 84/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-03", refs := [] }
] }

/-- DL 88/1998: Decreto-Lei n.º 88/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03. -/
def a206041 : Act := { key := "DL 88/1998", title := "Decreto-Lei n.º 88/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1998-04-03", refs := [] }
] }

/-- DL 86/1998: Decreto-Lei n.º 86/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03. -/
def a206042 : Act := { key := "DL 86/1998", title := "Decreto-Lei n.º 86/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1998-04-03", refs := [] }
] }

/-- DL 87/1998: Decreto-Lei n.º 87/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03. -/
def a206043 : Act := { key := "DL 87/1998", title := "Decreto-Lei n.º 87/98 - Diário da República n.º 79/1998, Série I-A de 1998-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-03", refs := [{ act := "DL 187/1988", art := "22", sub := "n1", ctx := "" }, { act := "DL 187/1988", art := "22", sub := "n2", ctx := "" }, { act := "DL 187/1988", art := "25", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-03", refs := [] }
] }

/-- DRR 5/1998/A: Decreto Regulamentar Regional n.º 5/98/A - Diário da República n.º 79/1998, Série I-B de 1998-04-03. -/
def a206057 : Act := { key := "DRR 5/1998/A", title := "Decreto Regulamentar Regional n.º 5/98/A - Diário da República n.º 79/1998, Série I-B de 1998-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1998-04-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1998-04-03", refs := [] }
] }

/-- DRR 6/1998/A: Decreto Regulamentar Regional n.º 6/98/A - Diário da República n.º 80/1998, Série I-B de 1998-04-04. -/
def a206059 : Act := { key := "DRR 6/1998/A", title := "Decreto Regulamentar Regional n.º 6/98/A - Diário da República n.º 80/1998, Série I-B de 1998-04-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-04", refs := [{ act := "DRR 6/1998/A", art := "1", sub := "", ctx := "decreto" }, { act := "DRR 6/1998/A", art := "2", sub := "", ctx := "decreto" }, { act := "DLR 22/1997/A", art := "2", sub := "a", ctx := "" }, { act := "DLR 22/1997/A", art := "2", sub := "k", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-04", refs := [{ act := "DRR 6/1998/A", art := "6", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-04", refs := [{ act := "DLR 22/1997/A", art := "2", sub := "a", ctx := "" }, { act := "DLR 22/1997/A", art := "2", sub := "k", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-04", refs := [{ act := "DRR 6/1998/A", art := "12", sub := "", ctx := "decreto" }, { act := "DRR 6/1998/A", art := "1", sub := "", ctx := "decreto" }, { act := "DRR 6/1998/A", art := "2", sub := "", ctx := "decreto" }, { act := "DLR 22/1997/A", art := "2", sub := "a", ctx := "" }, { act := "DLR 22/1997/A", art := "2", sub := "k", ctx := "" }, { act := "DRR 6/1998/A", art := "3", sub := "", ctx := "decreto" }, { act := "DRR 6/1998/A", art := "4", sub := "", ctx := "decreto" }, { act := "DRR 6/1998/A", art := "5", sub := "", ctx := "decreto" }, { act := "DRR 6/1998/A", art := "6", sub := "", ctx := "decreto" }] }
] }

/-- DRR 5/1998/M: Decreto Regulamentar Regional n.º 5/98/M - Diário da República n.º 80/1998, Série I-B de 1998-04-04. -/
def a206060 : Act := { key := "DRR 5/1998/M", title := "Decreto Regulamentar Regional n.º 5/98/M - Diário da República n.º 80/1998, Série I-B de 1998-04-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-04", refs := [{ act := "DRR 27/1992/M", art := "30", sub := "", ctx := "" }] }
] }

/-- DL 89/1998: Decreto-Lei n.º 89/98 - Diário da República n.º 81/1998, Série I-A de 1998-04-06. -/
def a206065 : Act := { key := "DL 89/1998", title := "Decreto-Lei n.º 89/98 - Diário da República n.º 81/1998, Série I-A de 1998-04-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-06", refs := [{ act := "DL 89/1998", art := "1", sub := "", ctx := "decreto" }, { act := "DL 89/1998", art := "2", sub := "", ctx := "decreto" }, { act := "DL 89/1998", art := "3", sub := "", ctx := "decreto" }, { act := "DL 89/1998", art := "4", sub := "", ctx := "decreto" }, { act := "DL 89/1998", art := "5", sub := "", ctx := "decreto" }, { act := "DL 89/1998", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-06", refs := [{ act := "DL 89/1998", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-06", refs := [{ act := "DL 89/1998", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-06", refs := [{ act := "DL 154/1991", art := "188", sub := "", ctx := "" }, { act := "DL 154/1991", art := "189", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-06", refs := [{ act := "DL 89/1998", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 89/1998", art := "9", sub := "n6/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-04-06", refs := [{ act := "DL 89/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1998-04-06", refs := [{ act := "DL 89/1998", art := "9", sub := "n6/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1998-04-06", refs := [] }
] }

/-- DR 4-A/1998: Decreto Regulamentar n.º 4-A/98 - Diário da República n.º 81/1998, 1º Suplemento, Série I-B de 1998-04-06. -/
def a206072 : Act := { key := "DR 4-A/1998", title := "Decreto Regulamentar n.º 4-A/98 - Diário da República n.º 81/1998, 1º Suplemento, Série I-B de 1998-04-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-06", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-06", refs := [] }
] }

/-- DL 89-A/1998: Decreto-Lei n.º 89-A/98 - Diário da República n.º 82/1998, 1º Suplemento, Série I-A de 1998-04-07. -/
def a206075 : Act := { key := "DL 89-A/1998", title := "Decreto-Lei n.º 89-A/98 - Diário da República n.º 82/1998, 1º Suplemento, Série I-A de 1998-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-07", refs := [{ act := "DL 147/1997", art := "25", sub := "", ctx := "" }, { act := "DL 147/1997", art := "27", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-07", refs := [{ act := "DL 89-A/1998", art := "7", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-07", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-07", refs := [{ act := "DL 47344/1966", art := "705", sub := "a", ctx := "" }] }
] }

/-- Lei 16/1998: Lei n.º 16/98 - Diário da República n.º 83/1998, Série I-A de 1998-04-08. -/
def a206078 : Act := { key := "Lei 16/1998", title := "Lei n.º 16/98 - Diário da República n.º 83/1998, Série I-A de 1998-04-08.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "60", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "61", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "63", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "65", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "66", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "67", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "68", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "69", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "70", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "71", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "72", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "73", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "74", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "75", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "76", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "77", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "78", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "79", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "80", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "81", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "82", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "83", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "84", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "85", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "86", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "87", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "88", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "89", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "90", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "91", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "92", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "93", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "94", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "95", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "96", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "97", status := .revoked, vigor := "1998-04-08", refs := [] },
    { ctx := "decreto", label := "98", status := .revoked, vigor := "1998-04-08", refs := [] }
] }

/-- DR 5/1998: Decreto Regulamentar n.º 5/98 - Diário da República n.º 84/1998, Série I-B de 1998-04-09. -/
def a206079 : Act := { key := "DR 5/1998", title := "Decreto Regulamentar n.º 5/98 - Diário da República n.º 84/1998, Série I-B de 1998-04-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1998-04-09", refs := [] }
] }

/-- DL 89-B/1998: Decreto-Lei n.º 89-B/98 - Diário da República n.º 84/1998, 1º Suplemento, Série I-A de 1998-04-09. -/
def a206080 : Act := { key := "DL 89-B/1998", title := "Decreto-Lei n.º 89-B/98 - Diário da República n.º 84/1998, 1º Suplemento, Série I-A de 1998-04-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-09", refs := [{ act := "Lei 2/2014", art := "40", sub := "n2", ctx := "" }, { act := "Lei 82-E/2014", art := "56", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1998-04-09", refs := [{ act := "DL 89-B/1998", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1998-04-09", refs := [{ act := "DL 89-B/1998", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1998-04-09", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1998-04-09", refs := [] }
] }

/-- DLR 7/1998/A: Decreto Legislativo Regional n.º 7/98/A - Diário da República n.º 86/1998, Série I-A de 1998-04-13. -/
def a206095 : Act := { key := "DLR 7/1998/A", title := "Decreto Legislativo Regional n.º 7/98/A - Diário da República n.º 86/1998, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-13", refs := [] }
] }

/-- DLR 8/1998/A: Decreto Legislativo Regional n.º 8/98/A - Diário da República n.º 86/1998, Série I-A de 1998-04-13. -/
def a206096 : Act := { key := "DLR 8/1998/A", title := "Decreto Legislativo Regional n.º 8/98/A - Diário da República n.º 86/1998, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-13", refs := [] }
] }

/-- DLR 9/1998/A: Decreto Legislativo Regional n.º 9/98/A - Diário da República n.º 86/1998, Série I-A de 1998-04-13. -/
def a206097 : Act := { key := "DLR 9/1998/A", title := "Decreto Legislativo Regional n.º 9/98/A - Diário da República n.º 86/1998, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-13", refs := [] }
] }

/-- DL 89-C/1998: Decreto-Lei n.º 89-C/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13. -/
def a206098 : Act := { key := "DL 89-C/1998", title := "Decreto-Lei n.º 89-C/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 357/1993", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 89-C/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-13", refs := [] }
] }

/-- DL 89-D/1998: Decreto-Lei n.º 89-D/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13. -/
def a206099 : Act := { key := "DL 89-D/1998", title := "Decreto-Lei n.º 89-D/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 357/1993", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 89-D/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-13", refs := [] }
] }

/-- DL 89-E/1998: Decreto-Lei n.º 89-E/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13. -/
def a206100 : Act := { key := "DL 89-E/1998", title := "Decreto-Lei n.º 89-E/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 89-E/1998", art := "1", sub := "", ctx := "decreto" }, { act := "DL 89-E/1998", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 357/1993", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-13", refs := [] }
] }

/-- DL 89-F/1998: Decreto-Lei n.º 89-F/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13. -/
def a206101 : Act := { key := "DL 89-F/1998", title := "Decreto-Lei n.º 89-F/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 89-F/1998", art := "1", sub := "", ctx := "decreto" }, { act := "DL 89-F/1998", art := "1", sub := "n2/a", ctx := "decreto" }, { act := "DL 89-F/1998", art := "1", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 89-F/1998", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 89-F/1998", art := "1", sub := "n1", ctx := "decreto" }, { act := "DL 89-F/1998", art := "1", sub := "", ctx := "decreto" }, { act := "DL 89-F/1998", art := "3", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-13", refs := [{ act := "DL 89-F/1998", art := "1", sub := "n1", ctx := "decreto" }, { act := "DL 89-F/1998", art := "1", sub := "n2", ctx := "decreto" }, { act := "DL 89-F/1998", art := "1", sub := "n2/a", ctx := "decreto" }, { act := "DL 89-F/1998", art := "1", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-13", refs := [] }
] }

/-- DL 89-G/1998: Decreto-Lei n.º 89-G/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13. -/
def a206102 : Act := { key := "DL 89-G/1998", title := "Decreto-Lei n.º 89-G/98 - Diário da República n.º 86/1998, 1º Suplemento, Série I-A de 1998-04-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-13", refs := [] }
] }

/-- DL 92/1998: Decreto-Lei n.º 92/98 - Diário da República n.º 87/1998, Série I-A de 1998-04-14. -/
def a206103 : Act := { key := "DL 92/1998", title := "Decreto-Lei n.º 92/98 - Diário da República n.º 87/1998, Série I-A de 1998-04-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-14", refs := [] }
] }

/-- DL 90/1998: Decreto-Lei n.º 90/98 - Diário da República n.º 87/1998, Série I-A de 1998-04-14. -/
def a206104 : Act := { key := "DL 90/1998", title := "Decreto-Lei n.º 90/98 - Diário da República n.º 87/1998, Série I-A de 1998-04-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-14", refs := [] }
] }

/-- DL 91/1998: Decreto-Lei n.º 91/98 - Diário da República n.º 87/1998, Série I-A de 1998-04-14. -/
def a206106 : Act := { key := "DL 91/1998", title := "Decreto-Lei n.º 91/98 - Diário da República n.º 87/1998, Série I-A de 1998-04-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-14", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-14", refs := [] }
] }

/-- Portaria 232/1998: Portaria n.º 232/98 - Diário da República n.º 87/1998, Série I-B de 1998-04-14. -/
def a206108 : Act := { key := "Portaria 232/1998", title := "Portaria n.º 232/98 - Diário da República n.º 87/1998, Série I-B de 1998-04-14.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1998-04-14", refs := [{ act := "DL 269-A/1995", art := "24", sub := "n1", ctx := "" }, { act := "DL 269-A/1995", art := "24", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1998-04-14", refs := [{ act := "DL 269-A/1995", art := "24", sub := "n1", ctx := "" }, { act := "DL 269-A/1995", art := "24", sub := "n2", ctx := "" }, { act := "DL 269-A/1995", art := "27", sub := "n2/b", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1998-04-14", refs := [{ act := "Portaria 232/1998", art := "4", sub := "n2", ctx := "anexo" }, { act := "Portaria 232/1998", art := "4", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1998-04-14", refs := [{ act := "Portaria 232/1998", art := "12", sub := "", ctx := "anexo" }, { act := "Portaria 232/1998", art := "14", sub := "", ctx := "anexo" }, { act := "Portaria 232/1998", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1998-04-14", refs := [{ act := "Portaria 232/1998", art := "13", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1998-04-14", refs := [{ act := "Portaria 232/1998", art := "6", sub := "n2/c", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1998-04-14", refs := [{ act := "Portaria 232/1998", art := "7", sub := "n1/e", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1998-04-14", refs := [{ act := "Portaria 232/1998", art := "4", sub := "n2", ctx := "anexo" }, { act := "Portaria 232/1998", art := "13", sub := "", ctx := "anexo" }, { act := "Portaria 232/1998", art := "14", sub := "", ctx := "anexo" }, { act := "DL 498/1988", art := "32", sub := "", ctx := "" }, { act := "DL 215/1995", art := "1", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1998-04-14", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1998-04-14", refs := [] }
] }

/-- DR 6/1998: Decreto Regulamentar n.º 6/98 - Diário da República n.º 87/1998, Série I-B de 1998-04-14. -/
def a206118 : Act := { key := "DR 6/1998", title := "Decreto Regulamentar n.º 6/98 - Diário da República n.º 87/1998, Série I-B de 1998-04-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-14", refs := [{ act := "DR 34/1993", art := "13", sub := "n2/e", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-14", refs := [] }
] }

/-- Decreto 11/1998: Decreto n.º 11/98 - Diário da República n.º 88/1998, Série I-A de 1998-04-15. -/
def a206121 : Act := { key := "Decreto 11/1998", title := "Decreto n.º 11/98 - Diário da República n.º 88/1998, Série I-A de 1998-04-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1998-04-15", refs := [] }
] }

/-- DL 94/1998: Decreto-Lei n.º 94/98 - Diário da República n.º 88/1998, Série I-A de 1998-04-15. -/
def a206122 : Act := { key := "DL 94/1998", title := "Decreto-Lei n.º 94/98 - Diário da República n.º 88/1998, Série I-A de 1998-04-15.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1998-04-15", refs := [] }
] }

/-- Portaria 238-A/1998: Portaria n.º 238-A/98 - Diário da República n.º 88/1998, 1º Suplemento, Série I-B de 1998-04-15. -/
def a206123 : Act := { key := "Portaria 238-A/1998", title := "Portaria n.º 238-A/98 - Diário da República n.º 88/1998, 1º Suplemento, Série I-B de 1998-04-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-15", refs := [{ act := "Portaria 238-A/1998", art := "2", sub := "", ctx := "decreto" }, { act := "Portaria 238-A/1998", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-15", refs := [{ act := "Portaria 238-A/1998", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1998-04-15", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1998-04-15", refs := [] }
] }

/-- Decreto 13/1998: Decreto n.º 13/98 - Diário da República n.º 90/1998, Série I-A de 1998-04-17. -/
def a206136 : Act := { key := "Decreto 13/1998", title := "Decreto n.º 13/98 - Diário da República n.º 90/1998, Série I-A de 1998-04-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-17", refs := [{ act := "Decreto 13/1998", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-17", refs := [{ act := "Decreto 13/1998", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-04-17", refs := [] }
] }

/-- Decreto 12/1998: Decreto n.º 12/98 - Diário da República n.º 90/1998, Série I-A de 1998-04-17. -/
def a206137 : Act := { key := "Decreto 12/1998", title := "Decreto n.º 12/98 - Diário da República n.º 90/1998, Série I-A de 1998-04-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-17", refs := [{ act := "Decreto 12/1998", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-17", refs := [{ act := "Decreto 12/1998", art := "2", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "anexo", label := "único", status := .inForce, vigor := "1998-04-17", refs := [] }
] }

/-- DL 94-A/1998: Decreto-Lei n.º 94-A/98 - Diário da República n.º 90/1998, 1º Suplemento, Série I-A de 1998-04-17. -/
def a206140 : Act := { key := "DL 94-A/1998", title := "Decreto-Lei n.º 94-A/98 - Diário da República n.º 90/1998, 1º Suplemento, Série I-A de 1998-04-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-A/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-17", refs := [{ act := "Lei 11/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-A/1998", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-A/1998", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 94-A/1998", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 94-A/1998", art := "5", sub := "n3", ctx := "decreto" }, { act := "DL 94-A/1998", art := "2", sub := "n1", ctx := "decreto" }, { act := "DL 94-A/1998", art := "7", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-A/1998", art := "2", sub := "n3", ctx := "decreto" }, { act := "DL 94-A/1998", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 94-A/1998", art := "5", sub := "n1", ctx := "decreto" }, { act := "DL 94-A/1998", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 94-A/1998", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 94-A/1998", art := "6", sub := "n3", ctx := "decreto" }, { act := "Lei 11/1990", art := "24", sub := "", ctx := "" }, { act := "DL 94-A/1998", art := "3", sub := "n2", ctx := "decreto" }, { act := "DL 94-A/1998", art := "3", sub := "n5", ctx := "decreto" }, { act := "DL 94-A/1998", art := "3", sub := "n3", ctx := "decreto" }, { act := "DL 94-A/1998", art := "5", sub := "n4", ctx := "decreto" }, { act := "DL 94-A/1998", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 94-A/1998", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-A/1998", art := "7", sub := "n2/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 142-A/1991", art := "339", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-A/1998", art := "7", sub := "", ctx := "decreto" }, { act := "DL 94-A/1998", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 262/1986", art := "385", sub := "n2", ctx := "" }, { act := "DL 142-A/1991", art := "346", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 262/1986", art := "384", sub := "n2/b", ctx := "" }, { act := "DL 142-A/1991", art := "346", sub := "", ctx := "" }, { act := "DL 262/1986", art := "384", sub := "n3", ctx := "" }, { act := "DL 142-A/1991", art := "347", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-A/1998", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1998-04-17", refs := [] }
] }

/-- DL 94-C/1998: Decreto-Lei n.º 94-C/98 - Diário da República n.º 90/1998, 2º Suplemento, Série I-A de 1998-04-17. -/
def a206141 : Act := { key := "DL 94-C/1998", title := "Decreto-Lei n.º 94-C/98 - Diário da República n.º 90/1998, 2º Suplemento, Série I-A de 1998-04-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-C/1998", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-17", refs := [{ act := "Lei 11/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-C/1998", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-C/1998", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 94-C/1998", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 94-C/1998", art := "5", sub := "n3", ctx := "decreto" }, { act := "DL 94-C/1998", art := "2", sub := "n1", ctx := "decreto" }, { act := "DL 94-C/1998", art := "7", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-C/1998", art := "2", sub := "n3", ctx := "decreto" }, { act := "DL 94-C/1998", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 94-C/1998", art := "5", sub := "n1", ctx := "decreto" }, { act := "DL 94-C/1998", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 94-C/1998", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 94-C/1998", art := "6", sub := "n3", ctx := "decreto" }, { act := "Lei 11/1990", art := "24", sub := "", ctx := "" }, { act := "DL 94-C/1998", art := "3", sub := "n2", ctx := "decreto" }, { act := "DL 94-C/1998", art := "3", sub := "n3", ctx := "decreto" }, { act := "DL 94-C/1998", art := "3", sub := "n5", ctx := "decreto" }, { act := "DL 94-C/1998", art := "5", sub := "n4", ctx := "decreto" }, { act := "DL 94-C/1998", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 94-C/1998", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-C/1998", art := "7", sub := "n2/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 142-A/1991", art := "339", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 94-C/1998", art := "7", sub := "", ctx := "decreto" }, { act := "DL 94-C/1998", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-17", refs := [{ act := "DL 262/1986", art := "385", sub := "n2", ctx := "" }, { act := "DL 78-A/1997", art := "12", sub := "n1", ctx := "" }, { act := "DL 142-A/1991", art := "346", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-17", refs := [] }
] }

/-- DL 94-D/1998: Decreto-Lei n.º 94-D/98 - Diário da República n.º 90/1998, 2º Suplemento, Série I-A de 1998-04-17. -/
def a206142 : Act := { key := "DL 94-D/1998", title := "Decreto-Lei n.º 94-D/98 - Diário da República n.º 90/1998, 2º Suplemento, Série I-A de 1998-04-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-17", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-17", refs := [] }
] }

/-- DL 97/1998: Decreto-Lei n.º 97/98 - Diário da República n.º 91/1998, Série I-A de 1998-04-18. -/
def a206143 : Act := { key := "DL 97/1998", title := "Decreto-Lei n.º 97/98 - Diário da República n.º 91/1998, Série I-A de 1998-04-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1998-04-18", refs := [] }
] }

/-- DL 96/1998: Decreto-Lei n.º 96/98 - Diário da República n.º 91/1998, Série I-A de 1998-04-18. -/
def a206144 : Act := { key := "DL 96/1998", title := "Decreto-Lei n.º 96/98 - Diário da República n.º 91/1998, Série I-A de 1998-04-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-18", refs := [] }
] }

/-- DL 95/1998: Decreto-Lei n.º 95/98 - Diário da República n.º 91/1998, Série I-A de 1998-04-18. -/
def a206145 : Act := { key := "DL 95/1998", title := "Decreto-Lei n.º 95/98 - Diário da República n.º 91/1998, Série I-A de 1998-04-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-18", refs := [] }
] }

/-- RCM 50/1998: Resolução do Conselho de Ministros n.º 50/98 - Diário da República n.º 92/1998, Série I-B de 1998-04-20. -/
def a206146 : Act := { key := "RCM 50/1998", title := "Resolução do Conselho de Ministros n.º 50/98 - Diário da República n.º 92/1998, Série I-B de 1998-04-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-20", refs := [{ act := "DR 2/1988", art := "3", sub := "n2/c", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-20", refs := [{ act := "RCM 50/1998", art := "13", sub := "", ctx := "" }, { act := "RCM 50/1998", art := "26", sub := "", ctx := "" }, { act := "RCM 50/1998", art := "28", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1998-04-20", refs := [{ act := "RCM 50/1998", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1998-04-20", refs := [{ act := "DL 46/1994", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1998-04-20", refs := [{ act := "RCM 50/1998", art := "26", sub := "", ctx := "decreto" }, { act := "RCM 50/1998", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1998-04-20", refs := [{ act := "RCM 50/1998", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1998-04-20", refs := [{ act := "RCM 50/1998", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1998-04-20", refs := [] }
] }

/-- RCM 49/1998: Resolução do Conselho de Ministros n.º 49/98 - Diário da República n.º 92/1998, Série I-B de 1998-04-20. -/
def a206147 : Act := { key := "RCM 49/1998", title := "Resolução do Conselho de Ministros n.º 49/98 - Diário da República n.º 92/1998, Série I-B de 1998-04-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-20", refs := [{ act := "DL 69/1990", art := "8", sub := "n4", ctx := "" }] }
] }

/-- DL 103/1998: Decreto-Lei n.º 103/98 - Diário da República n.º 93/1998, Série I-A de 1998-04-21. -/
def a206152 : Act := { key := "DL 103/1998", title := "Decreto-Lei n.º 103/98 - Diário da República n.º 93/1998, Série I-A de 1998-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-21", refs := [{ act := "Lei 113/1997", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-21", refs := [{ act := "DL 103/1998", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-21", refs := [] }
] }

/-- Lei 17/1998: Lei n.º 17/98 - Diário da República n.º 93/1998, Série I-A de 1998-04-21. -/
def a206153 : Act := { key := "Lei 17/1998", title := "Lei n.º 17/98 - Diário da República n.º 93/1998, Série I-A de 1998-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1998-04-21", refs := [{ act := "Lei 17/1998", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1998-04-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1998-04-21", refs := [{ act := "Lei 17/1998", art := "3", sub := "n2", ctx := "decreto" }, { act := "Lei 17/1998", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1998-04-21", refs := [] }
] }

/-- DL 99/1998: Decreto-Lei n.º 99/98 - Diário da República n.º 93/1998, Série I-A de 1998-04-21. -/
def a206154 : Act := { key := "DL 99/1998", title := "Decreto-Lei n.º 99/98 - Diário da República n.º 93/1998, Série I-A de 1998-04-21.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1998-04-21", refs := [] }
] }

end PtLaw.Acts