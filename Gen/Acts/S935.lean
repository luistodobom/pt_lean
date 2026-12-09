import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 16/2021: Portaria n.º 16/2021 - Diário da República n.º 12/2021, Série I de 2021-01-19 -/
def a266239 : Act := { key := "Portaria 16/2021", title := "Portaria n.º 16/2021 - Diário da República n.º 12/2021, Série I de 2021-01-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-19", refs := [] }
] }

/-- Decreto 3-B/2021: Decreto n.º 3-B/2021 - Diário da República n.º 12/2021, 1º Suplemento, Série I de 2021-01-19 -/
def a266240 : Act := { key := "Decreto 3-B/2021", title := "Decreto n.º 3-B/2021 - Diário da República n.º 12/2021, 1º Suplemento, Série I de 2021-01-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-A/2021", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "1", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "2", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "3", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "4", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "31", sub := "", ctx := "anexo5" }, { act := "Decreto 3-B/2021", art := "34", sub := "", ctx := "anexo5" }, { act := "Decreto 3-B/2021", art := "35", sub := "", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "4-A", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 9/2020", art := "11", sub := "", ctx := "" }] },
    { ctx := "anexo5", label := "5", status := .inForce, vigor := "2021-01-19", refs := [{ act := "DL 10-A/2020", art := "10", sub := "", ctx := "" }, { act := "DL 79-A/2020", art := "2", sub := "n4", ctx := "" }, { act := "Decreto 3-B/2021", art := "31", sub := "", ctx := "anexo5" }, { act := "DL 79-A/2020", art := "3", sub := "", ctx := "" }, { act := "DL 79-A/2020", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo5", label := "6", status := .inForce, vigor := "2021-01-19", refs := [{ act := "DL 10-A/2020", art := "13-B", sub := "", ctx := "" }] },
    { ctx := "anexo5", label := "7", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "8", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "9", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "10", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "11", status := .inForce, vigor := "2021-01-19", refs := [{ act := "DL 10-A/2020", art := "25-A", sub := "", ctx := "" }] },
    { ctx := "anexo5", label := "12", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "13", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "11", sub := "", ctx := "anexo5" }, { act := "Decreto 3-B/2021", art := "12", sub := "", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "14", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "19", sub := "", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "15", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "19", sub := "", ctx := "anexo5" }, { act := "Decreto 3-B/2021", art := "21", sub := "", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "15-A", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "16", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "17", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "18", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "20", sub := "", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "19", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "20", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "21", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "22", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "23", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "24", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "25", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "26", status := .inForce, vigor := "2021-01-19", refs := [{ act := "DL 5/2018", art := "8", sub := "", ctx := "" }] },
    { ctx := "anexo5", label := "27", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Lei 67/2013", art := "3", sub := "n3", ctx := "" }] },
    { ctx := "anexo5", label := "28", status := .inForce, vigor := "2021-01-19", refs := [{ act := "DL 10-A/2020", art := "13-B", sub := "", ctx := "" }] },
    { ctx := "anexo5", label := "29", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "30", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "31", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "20", sub := "n4", ctx := "anexo5" }, { act := "Decreto 3-B/2021", art := "20", sub := "n6", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "32", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "33", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "34", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "20", sub := "n4", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "35", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "20", sub := "n1", ctx := "anexo5" }, { act := "Decreto 3-B/2021", art := "20", sub := "n5", ctx := "anexo5" }] },
    { ctx := "anexo5", label := "35-A", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "36", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Lei 44/1986", art := "20", sub := "n4", ctx := "" }] },
    { ctx := "anexo5", label := "37", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "38", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Lei 44/1986", art := "28", sub := "n1", ctx := "" }] },
    { ctx := "anexo5", label := "39", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "40", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "41", status := .inForce, vigor := "2021-01-19", refs := [{ act := "DL 48/1995", art := "348", sub := "n1/b", ctx := "" }, { act := "Lei 44/1986", art := "7", sub := "", ctx := "" }, { act := "Decreto 3-B/2021", art := "4", sub := "", ctx := "" }, { act := "Decreto 3-B/2021", art := "5", sub := "", ctx := "" }, { act := "Decreto 3-B/2021", art := "14", sub := "", ctx := "" }, { act := "Decreto 3-B/2021", art := "15", sub := "", ctx := "" }] },
    { ctx := "anexo5", label := "42", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "43", status := .inForce, vigor := "2021-01-19", refs := [] },
    { ctx := "anexo5", label := "44", status := .inForce, vigor := "2021-01-19", refs := [{ act := "Decreto 3-B/2021", art := "3", sub := "n1/c", ctx := "anexo5" }] }
] }

/-- DL 8/2021: Decreto-Lei n.º 8/2021 - Diário da República n.º 13/2021, Série I de 2021-01-20 -/
def a266242 : Act := { key := "DL 8/2021", title := "Decreto-Lei n.º 8/2021 - Diário da República n.º 13/2021, Série I de 2021-01-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "4", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "8", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "20", sub := "", ctx := "anexo2" }, { act := "DL 31/2006", art := "13-A", sub := "", ctx := "" }, { act := "DL 8/2021", art := "19", sub := "", ctx := "anexo2" }, { act := "DL 178/2006", art := "3", sub := "ee", ctx := "" }, { act := "DL 8/2021", art := "14", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "8", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "7", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "4", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "8", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "4", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "8", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "9", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "4", sub := "n1", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "17", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "2", sub := "v", ctx := "anexo2" }, { act := "DL 8/2021", art := "2", sub := "q", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "4", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "8", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 92/2010", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "4", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "8", sub := "", ctx := "anexo2" }, { act := "Lei 50/2012", art := "2", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "19-A", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "24", sub := "n6", ctx := "anexo2" }, { act := "DL 8/2021", art := "17", sub := "n7", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "4", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "6", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 8/2021", art := "8", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "11", sub := "n2", ctx := "anexo2" }, { act := "DL 8/2021", art := "13", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2021-01-20", refs := [{ act := "Lei 50/2006", art := "38", sub := "", ctx := "" }, { act := "Lei 50/2006", art := "42", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "25", sub := "n1", ctx := "anexo2" }, { act := "Lei 50/2006", art := "73", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "anexo2", label := "34", status := .inForce, vigor := "2021-01-20", refs := [{ act := "DL 8/2021", art := "15", sub := "n1", ctx := "anexo2" }] }
] }

/-- Portaria 17/2021: Portaria n.º 17/2021 - Diário da República n.º 13/2021, Série I de 2021-01-20 -/
def a266243 : Act := { key := "Portaria 17/2021", title := "Portaria n.º 17/2021 - Diário da República n.º 13/2021, Série I de 2021-01-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-20", refs := [] }
] }

/-- Portaria 18/2021: Portaria n.º 18/2021 - Diário da República n.º 13/2021, Série I de 2021-01-20 -/
def a266244 : Act := { key := "Portaria 18/2021", title := "Portaria n.º 18/2021 - Diário da República n.º 13/2021, Série I de 2021-01-20", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-01-20", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2021-01-20", refs := [] }
] }

/-- Lei 2/2021: Lei n.º 2/2021 - Diário da República n.º 14/2021, Série I de 2021-01-21 -/
def a266245 : Act := { key := "Lei 2/2021", title := "Lei n.º 2/2021 - Diário da República n.º 14/2021, Série I de 2021-01-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Lei 2/2021", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Portaria 781/2009", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Lei 2/2021", art := "4", sub := "n4", ctx := "decreto" }, { act := "Lei 9/2009", art := "51", sub := "", ctx := "" }, { act := "Lei 2/2021", art := "3", sub := "f", ctx := "decreto" }, { act := "Lei 9/2009", art := "4", sub := "n2", ctx := "" }, { act := "Lei 9/2009", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Lei 2/2021", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Lei 9/2009", art := "51", sub := "", ctx := "" }, { act := "Lei 2/2021", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Lei 9/2009", art := "51", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Lei 2/2021", art := "11", sub := "", ctx := "decreto" }, { act := "Lei 2/2021", art := "13", sub := "", ctx := "decreto" }, { act := "Lei 2/2021", art := "5", sub := "n3/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-01-21", refs := [{ act := "Lei 7/2009", art := "548", sub := "", ctx := "" }, { act := "Lei 7/2009", art := "566", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-01-21", refs := [{ act := "DL 92/2010", art := "26", sub := "", ctx := "" }, { act := "DL 92/2010", art := "29", sub := "", ctx := "" }, { act := "Lei 9/2009", art := "51", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-01-21", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-01-21", refs := [] }
] }

/-- Lei 3/2021: Lei n.º 3/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22 -/
def a266247 : Act := { key := "Lei 3/2021", title := "Lei n.º 3/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] }
] }

/-- Lei 4/2021: Lei n.º 4/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22 -/
def a266248 : Act := { key := "Lei 4/2021", title := "Lei n.º 4/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-01-22", refs := [] }
] }

/-- RAR 2/2021: Resolução da Assembleia da República n.º 2/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22 -/
def a266249 : Act := { key := "RAR 2/2021", title := "Resolução da Assembleia da República n.º 2/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] }
] }

/-- Portaria 19/2021: Portaria n.º 19/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22 -/
def a266250 : Act := { key := "Portaria 19/2021", title := "Portaria n.º 19/2021 - Diário da República n.º 15/2021, Série I de 2021-01-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] }
] }

/-- DL 8-A/2021: Decreto-Lei n.º 8-A/2021 - Diário da República n.º 15/2021, 1º Suplemento, Série I de 2021-01-22 -/
def a266251 : Act := { key := "DL 8-A/2021", title := "Decreto-Lei n.º 8-A/2021 - Diário da República n.º 15/2021, 1º Suplemento, Série I de 2021-01-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 10-A/2020", art := "12", sub := "", ctx := "" }, { act := "DL 10-A/2020", art := "13", sub := "", ctx := "" }, { act := "DL 10-A/2020", art := "2", sub := "", ctx := "" }, { act := "DL 10-A/2020", art := "13-A", sub := "", ctx := "" }, { act := "DL 10-A/2020", art := "13-B", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 10-A/2020", art := "13-B", sub := "", ctx := "" }, { act := "DL 10-A/2020", art := "13-A", sub := "", ctx := "" }, { act := "Lei 81/2009", art := "17", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "3-A", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 2/1998", art := "176", sub := "n11", ctx := "" }, { act := "DL 2/1998", art := "177", sub := "", ctx := "" }, { act := "DL 2/1998", art := "179", sub := "", ctx := "" }, { act := "DL 2/1998", art := "181", sub := "", ctx := "" }, { act := "DL 2/1998", art := "189", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 8-A/2021", art := "2", sub := "a", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "p", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "r", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "w", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "q", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 8-A/2021", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 8-A/2021", art := "2", sub := "a", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "p", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "r", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "w", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "q", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 8-A/2021", art := "2", sub := "a", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "p", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "r", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "w", ctx := "anexo" }, { act := "DL 8-A/2021", art := "2", sub := "q", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-01-22", refs := [] }
] }

/-- Decreto 3-C/2021: Decreto n.º 3-C/2021 - Diário da República n.º 15/2021, 1º Suplemento, Série I de 2021-01-22 -/
def a266252 : Act := { key := "Decreto 3-C/2021", title := "Decreto n.º 3-C/2021 - Diário da República n.º 15/2021, 1º Suplemento, Série I de 2021-01-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-A/2021", art := "4", sub := "", ctx := "" }, { act := "Decreto 3-A/2021", art := "31", sub := "", ctx := "" }, { act := "Decreto 3-A/2021", art := "31-A", sub := "", ctx := "" }, { act := "Decreto 3-A/2021", art := "31-B", sub := "", ctx := "" }, { act := "Decreto 3-A/2021", art := "31-C", sub := "", ctx := "" }, { act := "Decreto 3-A/2021", art := "38", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "1", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "2", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "3", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "4", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "31", sub := "", ctx := "anexo3" }, { act := "Decreto 3-C/2021", art := "35", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "4-A", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 9/2020", art := "11", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "5", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 10-A/2020", art := "10", sub := "", ctx := "" }, { act := "DL 79-A/2020", art := "2", sub := "n4", ctx := "" }, { act := "Decreto 3-C/2021", art := "31", sub := "", ctx := "anexo3" }, { act := "DL 79-A/2020", art := "3", sub := "", ctx := "" }, { act := "DL 79-A/2020", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "6", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 10-A/2020", art := "13-B", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "7", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "8", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "9", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "10", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "11", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 10-A/2020", art := "25-A", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "12", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "13", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "11", sub := "", ctx := "anexo3" }, { act := "Decreto 3-C/2021", art := "12", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "14", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "19", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "15", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "19", sub := "", ctx := "anexo3" }, { act := "Decreto 3-C/2021", art := "21", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "15-A", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "16", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "17", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "18", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "20", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "19", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "20", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "21", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "22", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "23", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "24", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "25", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "26", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 5/2018", art := "8", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "27", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Lei 67/2013", art := "3", sub := "n3", ctx := "" }] },
    { ctx := "anexo3", label := "28", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 10-A/2020", art := "13-B", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "29", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "30", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "31", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 10-A/2020", art := "10", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "31-A", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "31-B", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "31-C", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "32", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "33", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "34", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "20", sub := "n4", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "35", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "20", sub := "n1", ctx := "anexo3" }, { act := "Decreto 3-C/2021", art := "20", sub := "n5", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "35-A", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "36", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Lei 44/1986", art := "20", sub := "n4", ctx := "" }] },
    { ctx := "anexo3", label := "37", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "38", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Lei 44/1986", art := "28", sub := "n1", ctx := "" }] },
    { ctx := "anexo3", label := "39", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "40", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "41", status := .inForce, vigor := "2021-01-22", refs := [{ act := "DL 48/1995", art := "348", sub := "n1/b", ctx := "" }, { act := "Lei 44/1986", art := "7", sub := "", ctx := "" }, { act := "Decreto 3-C/2021", art := "4", sub := "", ctx := "" }, { act := "Decreto 3-C/2021", art := "5", sub := "", ctx := "" }, { act := "Decreto 3-C/2021", art := "14", sub := "", ctx := "" }, { act := "Decreto 3-C/2021", art := "15", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "42", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "43", status := .inForce, vigor := "2021-01-22", refs := [] },
    { ctx := "anexo3", label := "44", status := .inForce, vigor := "2021-01-22", refs := [{ act := "Decreto 3-C/2021", art := "3", sub := "n1/c", ctx := "anexo3" }] }
] }

/-- Portaria 19-A/2021: Portaria n.º 19-A/2021 - Diário da República n.º 16/2021, 1º Suplemento, Série I de 2021-01-25 -/
def a266257 : Act := { key := "Portaria 19-A/2021", title := "Portaria n.º 19-A/2021 - Diário da República n.º 16/2021, 1º Suplemento, Série I de 2021-01-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Lei 75-B/2020", art := "156", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-25", refs := [{ act := "DL 220/2006", art := "24", sub := "", ctx := "" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/a", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/f", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/b", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/e", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/d", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/c", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "12", sub := "", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n7", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2/a", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/f", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/b", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/c", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/d", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/e", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/e/ii", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-01-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-01-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2/e/ii", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2/a", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/b", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/c", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n2/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-01-25", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-01-25", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-01-25", refs := [{ act := "Portaria 19-A/2021", art := "156", sub := "n2/a", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "154", sub := "", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n5", ctx := "decreto" }, { act := "Portaria 19-A/2021", art := "156", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-01-25", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-01-25", refs := [] }
] }

/-- Portaria 20/2021: Portaria n.º 20/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28 -/
def a266269 : Act := { key := "Portaria 20/2021", title := "Portaria n.º 20/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] }
] }

/-- Portaria 21/2021: Portaria n.º 21/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28 -/
def a266270 : Act := { key := "Portaria 21/2021", title := "Portaria n.º 21/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Lei 7/2007", art := "5", sub := "n2", ctx := "" }, { act := "DL 4/2015", art := "112", sub := "n1/e", ctx := "" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 21/2021", art := "10", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 21/2021", art := "10", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 21/2021", art := "8", sub := "n3", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo3", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo3", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo3", label := "3", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo3", label := "4", status := .inForce, vigor := "2021-01-28", refs := [{ act := "DL 37/2016", art := "9", sub := "n1", ctx := "" }] },
    { ctx := "anexo3", label := "5", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo3", label := "6", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo3", label := "7", status := .inForce, vigor := "2021-01-28", refs := [] }
] }

/-- Portaria 22/2021: Portaria n.º 22/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28 -/
def a266271 : Act := { key := "Portaria 22/2021", title := "Portaria n.º 22/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-28", refs := [] }
] }

/-- Portaria 23/2021: Portaria n.º 23/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28 -/
def a266272 : Act := { key := "Portaria 23/2021", title := "Portaria n.º 23/2021 - Diário da República n.º 19/2021, Série I de 2021-01-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 214/2019", art := "11", sub := "n3", ctx := "" }, { act := "Portaria 214/2019", art := "11", sub := "n4", ctx := "" }, { act := "Portaria 214/2019", art := "11", sub := "n2/a", ctx := "" }, { act := "Portaria 214/2019", art := "11", sub := "n2/b", ctx := "" }, { act := "Portaria 214/2019", art := "11", sub := "n2/d", ctx := "" }, { act := "Portaria 214/2019", art := "10", sub := "", ctx := "" }, { act := "Portaria 214/2019", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 23/2021", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 23/2021", art := "3", sub := "", ctx := "anexo" }, { act := "Portaria 23/2021", art := "4", sub := "", ctx := "anexo" }, { act := "DL 70/2010", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 23/2021", art := "5", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 207/2020", art := "6", sub := "n5", ctx := "" }, { act := "Portaria 206/2020", art := "3", sub := "n1/n", ctx := "" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 23/2021", art := "4", sub := "n2", ctx := "anexo" }, { act := "Portaria 23/2021", art := "4", sub := "n6", ctx := "anexo" }, { act := "Portaria 23/2021", art := "4", sub := "n8", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 23/2021", art := "3", sub := "n1/c", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 23/2021", art := "5", sub := "n1", ctx := "anexo" }, { act := "Portaria 23/2021", art := "5", sub := "n3", ctx := "anexo" }, { act := "Portaria 23/2021", art := "5", sub := "n4", ctx := "anexo" }, { act := "Portaria 23/2021", art := "9", sub := "b", ctx := "anexo" }, { act := "Portaria 23/2021", art := "9", sub := "n2", ctx := "anexo" }, { act := "Portaria 23/2021", art := "9", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-01-28", refs := [{ act := "Portaria 23/2021", art := "5", sub := "n1", ctx := "anexo" }, { act := "Portaria 23/2021", art := "9", sub := "", ctx := "anexo" }, { act := "Portaria 23/2021", art := "4", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-01-28", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-01-28", refs := [] }
] }

/-- DL 9/2021: Decreto-Lei n.º 9/2021 - Diário da República n.º 20/2021, Série I de 2021-01-29 -/
def a266277 : Act := { key := "DL 9/2021", title := "Decreto-Lei n.º 9/2021 - Diário da República n.º 20/2021, Série I de 2021-01-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "113", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "114", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "120", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "121", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "122", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "123", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "124", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "125", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "126", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "127", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "128", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "129", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "130", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "131", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "132", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "133", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "134", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "135", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "136", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "137", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "138", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "139", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "140", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "141", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "142", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "143", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "144", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "145", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "146", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "147", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "148", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "149", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "150", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "151", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "152", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "153", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "154", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "155", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "156", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "157", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "158", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "159", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "160", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "161", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "162", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "163", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "164", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "165", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "166", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "167", status := .inForce, vigor := "2021-01-29", refs := [] }
] }

/-- DRR 1-D/2021/A: Decreto Regulamentar Regional n.º 1-D/2021/A - Diário da República n.º 20/2021, 2º Suplemento, Série I de 2021-01-29 -/
def a266281 : Act := { key := "DRR 1-D/2021/A", title := "Decreto Regulamentar Regional n.º 1-D/2021/A - Diário da República n.º 20/2021, 2º Suplemento, Série I de 2021-01-29", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2021-01-29", refs := [] }
] }

/-- Portaria 25-A/2021: Portaria n.º 25-A/2021 - Diário da República n.º 20/2021, 3º Suplemento, Série I de 2021-01-29 -/
def a266282 : Act := { key := "Portaria 25-A/2021", title := "Portaria n.º 25-A/2021 - Diário da República n.º 20/2021, 3º Suplemento, Série I de 2021-01-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-01-29", refs := [{ act := "Decreto 3-A/2021", art := "31-B", sub := "n1", ctx := "" }, { act := "Decreto 3-A/2021", art := "31-A", sub := "", ctx := "" }, { act := "Decreto 3-D/2021", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-01-29", refs := [{ act := "Decreto 3-A/2021", art := "31", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-01-29", refs := [{ act := "Decreto 3-A/2021", art := "31-B", sub := "n1", ctx := "" }, { act := "Decreto 3-A/2021", art := "31-A", sub := "", ctx := "" }, { act := "Decreto 3-D/2021", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-01-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-01-29", refs := [] }
] }

/-- DL 10/2021: Decreto-Lei n.º 10/2021 - Diário da República n.º 21/2021, Série I de 2021-02-01 -/
def a266296 : Act := { key := "DL 10/2021", title := "Decreto-Lei n.º 10/2021 - Diário da República n.º 21/2021, Série I de 2021-02-01", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2021-02-01", refs := [] }
] }

/-- Lei 4-A/2021: Lei n.º 4-A/2021 - Diário da República n.º 21/2021, 1º Suplemento, Série I de 2021-02-01 -/
def a266297 : Act := { key := "Lei 4-A/2021", title := "Lei n.º 4-A/2021 - Diário da República n.º 21/2021, 1º Suplemento, Série I de 2021-02-01", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-01", refs := [{ act := "Lei 2/2020", art := "168-A", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-01", refs := [] }
] }

/-- Lei 4-B/2021: Lei n.º 4-B/2021 - Diário da República n.º 21/2021, 1º Suplemento, Série I de 2021-02-01 -/
def a266298 : Act := { key := "Lei 4-B/2021", title := "Lei n.º 4-B/2021 - Diário da República n.º 21/2021, 1º Suplemento, Série I de 2021-02-01", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-02-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-02-01", refs := [] }
] }

/-- Portaria 26/2021: Portaria n.º 26/2021 - Diário da República n.º 22/2021, Série I de 2021-02-02 -/
def a266309 : Act := { key := "Portaria 26/2021", title := "Portaria n.º 26/2021 - Diário da República n.º 22/2021, Série I de 2021-02-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-02", refs := [{ act := "DL 74/2014", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-02", refs := [] }
] }

/-- Portaria 26-A/2021: Portaria n.º 26-A/2021 - Diário da República n.º 22/2021, 1º Suplemento, Série I de 2021-02-02 -/
def a266310 : Act := { key := "Portaria 26-A/2021", title := "Portaria n.º 26-A/2021 - Diário da República n.º 22/2021, 1º Suplemento, Série I de 2021-02-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-02", refs := [{ act := "Lei 4-C/2020", art := "3", sub := "", ctx := "" }, { act := "Lei 4-C/2020", art := "5", sub := "", ctx := "" }, { act := "Lei 4-C/2020", art := "14", sub := "", ctx := "" }, { act := "Lei 27-A/2020", art := "168-B", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-02", refs := [{ act := "Lei 4-C/2020", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-02", refs := [] }
] }

/-- RAR 37-A/2021: Resolução da Assembleia da República n.º 37-A/2021 - Diário da República n.º 22/2021, 2º Suplemento, Série I de 2021-02-02 -/
def a266312 : Act := { key := "RAR 37-A/2021", title := "Resolução da Assembleia da República n.º 37-A/2021 - Diário da República n.º 22/2021, 2º Suplemento, Série I de 2021-02-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-02", refs := [{ act := "RAR 37-A/2021", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-02", refs := [{ act := "RAR 37-A/2021", art := "3", sub := "", ctx := "decreto" }, { act := "RAR 37-A/2021", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-02", refs := [{ act := "RAR 37-A/2021", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-02", refs := [{ act := "RAR 37-A/2021", art := "2", sub := "n1/a", ctx := "decreto" }, { act := "RAR 37-A/2021", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 37-A/2021", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-02", refs := [{ act := "RAR 37-A/2021", art := "311", sub := "", ctx := "decreto" }, { act := "RAR 37-A/2021", art := "8", sub := "", ctx := "decreto" }, { act := "RAR 37-A/2021", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-02", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-02", refs := [] }
] }

/-- Portaria 27/2021: Portaria n.º 27/2021 - Diário da República n.º 25/2021, Série I de 2021-02-05 -/
def a266336 : Act := { key := "Portaria 27/2021", title := "Portaria n.º 27/2021 - Diário da República n.º 25/2021, Série I de 2021-02-05", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-05", refs := [] }
] }

/-- DRR 1-E/2021/A: Decreto Regulamentar Regional n.º 1-E/2021/A - Diário da República n.º 25/2021, 1º Suplemento, Série I de 2021-02-05 -/
def a266337 : Act := { key := "DRR 1-E/2021/A", title := "Decreto Regulamentar Regional n.º 1-E/2021/A - Diário da República n.º 25/2021, 1º Suplemento, Série I de 2021-02-05", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-05", refs := [{ act := "DRR 23/2020/A", art := "3", sub := "", ctx := "" }, { act := "DRR 23/2020/A", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-05", refs := [{ act := "DRR 1-E/2021/A", art := "6", sub := "", ctx := "decreto" }, { act := "DRR 1-E/2021/A", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-05", refs := [{ act := "DRR 1-E/2021/A", art := "10", sub := "", ctx := "" }, { act := "DRR 1-E/2021/A", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-05", refs := [{ act := "DRR 1-E/2021/A", art := "12", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-02-05", refs := [{ act := "DRR 1-E/2021/A", art := "12", sub := "n4/a", ctx := "decreto" }, { act := "DRR 1-E/2021/A", art := "12", sub := "n4/i", ctx := "decreto" }, { act := "DRR 1-E/2021/A", art := "12", sub := "n4/n", ctx := "decreto" }, { act := "DRR 1-E/2021/A", art := "12", sub := "n4/o", ctx := "decreto" }, { act := "DRR 1-E/2021/A", art := "12", sub := "n4/s", ctx := "decreto" }, { act := "DRR 1-E/2021/A", art := "12", sub := "n4/t", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-02-05", refs := [{ act := "DRR 1-E/2021/A", art := "15", sub := "", ctx := "decreto" }, { act := "DL 48/1995", art := "348", sub := "n1/b", ctx := "" }, { act := "Lei 44/1986", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-02-05", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-02-05", refs := [] }
] }

/-- DL 11/2021: Decreto-Lei n.º 11/2021 - Diário da República n.º 26/2021, Série I de 2021-02-08 -/
def a266341 : Act := { key := "DL 11/2021", title := "Decreto-Lei n.º 11/2021 - Diário da República n.º 26/2021, Série I de 2021-02-08", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-08", refs := [{ act := "DL 126-A/2017", art := "36", sub := "", ctx := "" }, { act := "DL 126-A/2017", art := "15", sub := "", ctx := "" }, { act := "DL 126-A/2017", art := "29", sub := "", ctx := "" }, { act := "Portaria 64/2020", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-08", refs := [] }
] }

/-- Portaria 28/2021: Portaria n.º 28/2021 - Diário da República n.º 26/2021, Série I de 2021-02-08 -/
def a266342 : Act := { key := "Portaria 28/2021", title := "Portaria n.º 28/2021 - Diário da República n.º 26/2021, Série I de 2021-02-08", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-08", refs := [{ act := "Portaria 85-A/2020", art := "4", sub := "", ctx := "" }, { act := "Portaria 85-A/2020", art := "5", sub := "", ctx := "" }, { act := "Portaria 85-A/2020", art := "6", sub := "", ctx := "" }, { act := "Portaria 85-A/2020", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-08", refs := [{ act := "Lei 7/2009", art := "359", sub := "", ctx := "" }, { act := "Lei 7/2009", art := "367", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-08", refs := [{ act := "Portaria 31/2014", art := "7", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-08", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-08", refs := [] }
] }

/-- DL 13/2021: Decreto-Lei n.º 13/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10 -/
def a266347 : Act := { key := "DL 13/2021", title := "Decreto-Lei n.º 13/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-02-10", refs := [{ act := "DL 13/2021", art := "5", sub := "n2", ctx := "anexo" }, { act := "DL 13/2021", art := "5", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-02-10", refs := [{ act := "DL 13/2021", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-02-10", refs := [{ act := "DL 8/2019", art := "25", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-02-10", refs := [{ act := "DL 13/2021", art := "1", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2021-02-10", refs := [] }
] }

/-- Portaria 30/2021: Portaria n.º 30/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10 -/
def a266350 : Act := { key := "Portaria 30/2021", title := "Portaria n.º 30/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-10", refs := [{ act := "RCM 180/2008", art := "10", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-10", refs := [{ act := "Portaria 30/2021", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-10", refs := [{ act := "Portaria 30/2021", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-10", refs := [{ act := "DL 142/2008", art := "38", sub := "", ctx := "" }, { act := "Portaria 30/2021", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-02-10", refs := [{ act := "Portaria 30/2021", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-02-10", refs := [] }
] }

/-- Portaria 31/2021: Portaria n.º 31/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10 -/
def a266351 : Act := { key := "Portaria 31/2021", title := "Portaria n.º 31/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-02-10", refs := [] }
] }

/-- Portaria 32/2021: Portaria n.º 32/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10 -/
def a266352 : Act := { key := "Portaria 32/2021", title := "Portaria n.º 32/2021 - Diário da República n.º 28/2021, Série I de 2021-02-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-10", refs := [{ act := "Lei 50/2018", art := "26", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-10", refs := [] }
] }

/-- RAR 63/2021: Resolução da Assembleia da República n.º 63/2021 - Diário da República n.º 29/2021, Série I de 2021-02-11 -/
def a266354 : Act := { key := "RAR 63/2021", title := "Resolução da Assembleia da República n.º 63/2021 - Diário da República n.º 29/2021, Série I de 2021-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-11", refs := [{ act := "RAR 63/2021", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-11", refs := [{ act := "RAR 63/2021", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 63/2021", art := "9", sub := "", ctx := "decreto" }, { act := "RAR 63/2021", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-11", refs := [{ act := "RAR 63/2021", art := "9", sub := "", ctx := "decreto" }, { act := "RAR 63/2021", art := "10", sub := "", ctx := "decreto" }, { act := "RAR 63/2021", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-02-11", refs := [{ act := "RAR 63/2021", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-02-11", refs := [] }
] }

/-- Portaria 33/2021: Portaria n.º 33/2021 - Diário da República n.º 29/2021, Série I de 2021-02-11 -/
def a266355 : Act := { key := "Portaria 33/2021", title := "Portaria n.º 33/2021 - Diário da República n.º 29/2021, Série I de 2021-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "1", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "2", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "2-A", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "3", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "4", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "5", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "5-A", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "6", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "7", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "6", sub := "a", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "6", sub := "b", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "8", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "9", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "10", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "7", sub := "", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "16", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "11", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "3", sub := "n2", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "12", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "12", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 151/2016", art := "14", sub := "n7", ctx := "" }, { act := "Portaria 33/2021", art := "7", sub := "n3", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "13", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "6", sub := "b", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "14", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "10", sub := "", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "15", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "16", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "17", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "12", sub := "n1/a", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "12", sub := "n1/b", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "18", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "9", sub := "n2", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "9", sub := "n3", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "19", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "20", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "21", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "25", sub := "n1/e", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "25", sub := "n1/a", ctx := "anexo3" }] },
    { ctx := "anexo3", label := "22", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "23", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "24", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "25", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "26", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "27", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 151/2016", art := "14", sub := "n7", ctx := "" }] },
    { ctx := "anexo3", label := "28", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "29", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "30", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "31", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "32", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "33", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "34", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "34-A", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "34-B", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "34-C", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "34-D", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "anexo3", label := "35", status := .inForce, vigor := "2021-02-11", refs := [{ act := "Portaria 33/2021", art := "15", sub := "n5", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "15", sub := "n6", ctx := "anexo3" }, { act := "Portaria 33/2021", art := "15", sub := "n7", ctx := "anexo3" }] }
] }

/-- DRR 2/2021/M: Decreto Regulamentar Regional n.º 2/2021/M - Diário da República n.º 29/2021, Série I de 2021-02-11 -/
def a266356 : Act := { key := "DRR 2/2021/M", title := "Decreto Regulamentar Regional n.º 2/2021/M - Diário da República n.º 29/2021, Série I de 2021-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-11", refs := [] }
] }

/-- RAR 64/2021: Resolução da Assembleia da República n.º 64/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12 -/
def a266360 : Act := { key := "RAR 64/2021", title := "Resolução da Assembleia da República n.º 64/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 64/2021", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "n1/a", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/b", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/c", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/e", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/f", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/g", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/h", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/i", ctx := "decreto" }, { act := "RAR 64/2021", art := "15", sub := "", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n1/d", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "8", sub := "n1", ctx := "decreto" }, { act := "RAR 64/2021", art := "21", sub := "n4/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n1/b", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n1/c", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n1/d", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n1/e", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n2", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n5/a", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n5/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n1", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "16", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-02-12", refs := [{ act := "RAR 64/2021", art := "22", sub := "", ctx := "decreto" }, { act := "RAR 64/2021", art := "8", sub := "n2", ctx := "decreto" }, { act := "RAR 64/2021", art := "1", sub := "n4/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-02-12", refs := [] }
] }

/-- DL 14/2021: Decreto-Lei n.º 14/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12 -/
def a266361 : Act := { key := "DL 14/2021", title := "Decreto-Lei n.º 14/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-12", refs := [{ act := "Lei 23/2007", art := "98", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-12", refs := [] }
] }

/-- Portaria 34/2021: Portaria n.º 34/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12 -/
def a266362 : Act := { key := "Portaria 34/2021", title := "Portaria n.º 34/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-02-12", refs := [] }
] }

/-- Portaria 35/2021: Portaria n.º 35/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12 -/
def a266363 : Act := { key := "Portaria 35/2021", title := "Portaria n.º 35/2021 - Diário da República n.º 30/2021, Série I de 2021-02-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-12", refs := [{ act := "DL 119/2012", art := "9", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-12", refs := [] }
] }

/-- DL 14-A/2021: Decreto-Lei n.º 14-A/2021 - Diário da República n.º 30/2021, 2º Suplemento, Série I de 2021-02-12 -/
def a266365 : Act := { key := "DL 14-A/2021", title := "Decreto-Lei n.º 14-A/2021 - Diário da República n.º 30/2021, 2º Suplemento, Série I de 2021-02-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-12", refs := [{ act := "Lei 67/2013", art := "3", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-12", refs := [{ act := "DL 14-A/2021", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-12", refs := [{ act := "DL 14-A/2021", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-12", refs := [{ act := "DL 151-A/2000", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-12", refs := [] }
] }

/-- Decreto 3-E/2021: Decreto n.º 3-E/2021 - Diário da República n.º 30/2021, 2º Suplemento, Série I de 2021-02-12 -/
def a266366 : Act := { key := "Decreto 3-E/2021", title := "Decreto n.º 3-E/2021 - Diário da República n.º 30/2021, 2º Suplemento, Série I de 2021-02-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-12", refs := [] }
] }

/-- RAR 65/2021: Resolução da Assembleia da República n.º 65/2021 - Diário da República n.º 31/2021, Série I de 2021-02-15 -/
def a266368 : Act := { key := "RAR 65/2021", title := "Resolução da Assembleia da República n.º 65/2021 - Diário da República n.º 31/2021, Série I de 2021-02-15", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2021-02-15", refs := [] }
] }

/-- Portaria 37/2021: Portaria n.º 37/2021 - Diário da República n.º 31/2021, Série I de 2021-02-15 -/
def a266369 : Act := { key := "Portaria 37/2021", title := "Portaria n.º 37/2021 - Diário da República n.º 31/2021, Série I de 2021-02-15", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-02-15", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-02-15", refs := [] }
] }

/-- Resolução da Assembleia Legislativa da Região Autónoma da Madeira 5/2021/M: Resolução da Assembleia Legislativa da Região Autónoma da Madeira n.º 5/2021/M - Diário da República n.º 34/2021, Série I de 2021-02-18 -/
def a266378 : Act := { key := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 5/2021/M", title := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira n.º 5/2021/M - Diário da República n.º 34/2021, Série I de 2021-02-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-18", refs := [{ act := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 5/2021/M", art := "4", sub := "", ctx := "" }, { act := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 5/2021/M", art := "5", sub := "", ctx := "" }, { act := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 5/2021/M", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-18", refs := [{ act := "Resolução da Assembleia Legislativa da Região Autónoma da Madeira 5/2021/M", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-18", refs := [] }
] }

/-- Lei 5/2021: Lei n.º 5/2021 - Diário da República n.º 35/2021, Série I de 2021-02-19 -/
def a266382 : Act := { key := "Lei 5/2021", title := "Lei n.º 5/2021 - Diário da República n.º 35/2021, Série I de 2021-02-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-19", refs := [{ act := "Lei 5/2006", art := "31", sub := "n3", ctx := "" }, { act := "Lei 5/2006", art := "37", sub := "n2", ctx := "" }, { act := "Lei 5/2006", art := "97", sub := "n1", ctx := "" }, { act := "Lei 5/2006", art := "99-A", sub := "n1", ctx := "" }, { act := "Lei 5/2006", art := "99-A", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-19", refs := [] }
] }

/-- Lei 6/2021: Lei n.º 6/2021 - Diário da República n.º 35/2021, Série I de 2021-02-19 -/
def a266383 : Act := { key := "Lei 6/2021", title := "Lei n.º 6/2021 - Diário da República n.º 35/2021, Série I de 2021-02-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-19", refs := [{ act := "Lei 50/2019", art := "7", sub := "n2", ctx := "" }, { act := "Lei 5/2006", art := "32", sub := "", ctx := "" }, { act := "Lei 5/2006", art := "99", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-19", refs := [] }
] }

/-- DLR 3/2021/M: Decreto Legislativo Regional n.º 3/2021/M - Diário da República n.º 35/2021, Série I de 2021-02-19 -/
def a266384 : Act := { key := "DLR 3/2021/M", title := "Decreto Legislativo Regional n.º 3/2021/M - Diário da República n.º 35/2021, Série I de 2021-02-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-19", refs := [{ act := "DL 220/2008", art := "15-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-02-19", refs := [{ act := "DL 220/2008", art := "15", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-02-19", refs := [{ act := "DL 220/2008", art := "15", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-02-19", refs := [{ act := "DL 220/2008", art := "21", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-02-19", refs := [{ act := "DL 220/2008", art := "35", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-02-19", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-02-19", refs := [] }
] }

/-- Portaria 40/2021: Portaria n.º 40/2021 - Diário da República n.º 36/2021, Série I de 2021-02-22 -/
def a266387 : Act := { key := "Portaria 40/2021", title := "Portaria n.º 40/2021 - Diário da República n.º 36/2021, Série I de 2021-02-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-22", refs := [] }
] }

/-- Portaria 41/2021: Portaria n.º 41/2021 - Diário da República n.º 36/2021, Série I de 2021-02-22 -/
def a266388 : Act := { key := "Portaria 41/2021", title := "Portaria n.º 41/2021 - Diário da República n.º 36/2021, Série I de 2021-02-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-22", refs := [] }
] }

/-- Portaria 42/2021: Portaria n.º 42/2021 - Diário da República n.º 36/2021, Série I de 2021-02-22 -/
def a266389 : Act := { key := "Portaria 42/2021", title := "Portaria n.º 42/2021 - Diário da República n.º 36/2021, Série I de 2021-02-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-22", refs := [] }
] }

/-- DL 14-B/2021: Decreto-Lei n.º 14-B/2021 - Diário da República n.º 36/2021, 1º Suplemento, Série I de 2021-02-22 -/
def a266392 : Act := { key := "DL 14-B/2021", title := "Decreto-Lei n.º 14-B/2021 - Diário da República n.º 36/2021, 1º Suplemento, Série I de 2021-02-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-22", refs := [] }
] }

/-- DR 1-A/2021: Decreto Regulamentar n.º 1-A/2021 - Diário da República n.º 36/2021, 1º Suplemento, Série I de 2021-02-22 -/
def a266393 : Act := { key := "DR 1-A/2021", title := "Decreto Regulamentar n.º 1-A/2021 - Diário da República n.º 36/2021, 1º Suplemento, Série I de 2021-02-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-22", refs := [{ act := "Lei 75-B/2020", art := "75", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-22", refs := [{ act := "Lei 2/2020", art := "71", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-22", refs := [{ act := "DR 1-A/2021", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-22", refs := [{ act := "DR 1-A/2021", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-22", refs := [] }
] }

/-- Portaria 43/2021: Portaria n.º 43/2021 - Diário da República n.º 37/2021, Série I de 2021-02-23 -/
def a266396 : Act := { key := "Portaria 43/2021", title := "Portaria n.º 43/2021 - Diário da República n.º 37/2021, Série I de 2021-02-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-23", refs := [] }
] }

/-- Portaria 44/2021: Portaria n.º 44/2021 - Diário da República n.º 37/2021, Série I de 2021-02-23 -/
def a266397 : Act := { key := "Portaria 44/2021", title := "Portaria n.º 44/2021 - Diário da República n.º 37/2021, Série I de 2021-02-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-23", refs := [] }
] }

/-- DLR 1/2021/A: Decreto Legislativo Regional n.º 1/2021/A - Diário da República n.º 39/2021, Série I de 2021-02-25 -/
def a266403 : Act := { key := "DLR 1/2021/A", title := "Decreto Legislativo Regional n.º 1/2021/A - Diário da República n.º 39/2021, Série I de 2021-02-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DLR 23/1989/A", art := "2", sub := "c", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-25", refs := [] }
] }

/-- DRR 3/2021/M: Decreto Regulamentar Regional n.º 3/2021/M - Diário da República n.º 39/2021, Série I de 2021-02-25 -/
def a266405 : Act := { key := "DRR 3/2021/M", title := "Decreto Regulamentar Regional n.º 3/2021/M - Diário da República n.º 39/2021, Série I de 2021-02-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-25", refs := [] }
] }

/-- DL 16-A/2021: Decreto-Lei n.º 16-A/2021 - Diário da República n.º 39/2021, 1º Suplemento, Série I de 2021-02-25 -/
def a266406 : Act := { key := "DL 16-A/2021", title := "Decreto-Lei n.º 16-A/2021 - Diário da República n.º 39/2021, 1º Suplemento, Série I de 2021-02-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 187/2007", art := "21", sub := "", ctx := "" }, { act := "DL 187/2007", art := "21-A", sub := "", ctx := "" }, { act := "DL 187/2007", art := "21", sub := "n4", ctx := "" }, { act := "DL 187/2007", art := "21", sub := "n5", ctx := "" }, { act := "DL 187/2007", art := "21-A", sub := "n3", ctx := "" }, { act := "DL 187/2007", art := "21-A", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "29", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "31", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "96", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "12", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "12", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "35", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "21-A", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "20", sub := "n1/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "20", sub := "n1/c", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "20", sub := "n1/d", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "20", sub := "n1/e", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "20", sub := "n1/a", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/c", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/d", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/e", ctx := "anexo" }] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "32", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "33", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "33", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "12", sub := "n2", ctx := "anexo" }, { act := "DL 16-A/2021", art := "12", sub := "n3", ctx := "anexo" }, { act := "DL 16-A/2021", art := "12", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "44", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "45", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "55", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "20", sub := "n1/a", ctx := "anexo" }, { act := "DL 16-A/2021", art := "21-A", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "37", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/c", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/d", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/e", ctx := "anexo" }] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "11", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "39", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/b", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/c", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/d", ctx := "anexo" }, { act := "DL 16-A/2021", art := "20", sub := "n1/e", ctx := "anexo" }] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "39", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "44", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "45", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "21-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "49-A", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "44", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "45", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "58", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "59", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "27", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "60", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "61", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "62", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "79", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "63", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "64", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "65", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "15", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "66", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "67", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "68", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "69", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "70", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "71", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "68", sub := "n2", ctx := "anexo" }, { act := "DL 16-A/2021", art := "68", sub := "n1", ctx := "anexo" }, { act := "DL 16-A/2021", art := "70", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "44", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "45", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "72", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "68", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "73", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "68", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "74", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "75", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "76", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "10", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "77", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "78", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "79", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "62", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "80", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "81", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "82", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "83", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "78", sub := "c", ctx := "anexo" }, { act := "DL 16-A/2021", art := "81", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "84", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "85", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "77", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "80", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "82", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "86", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "78", sub := "c", ctx := "anexo" }, { act := "DL 16-A/2021", art := "81", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "87", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "88", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "89", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "90", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "91", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "92", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "20", sub := "n7", ctx := "anexo" }, { act := "DL 16-A/2021", art := "61", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "62", sub := "n2", ctx := "anexo" }, { act := "DL 16-A/2021", art := "62", sub := "n3", ctx := "anexo" }, { act := "DL 16-A/2021", art := "77", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "78", sub := "a", ctx := "anexo" }, { act := "DL 16-A/2021", art := "79", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "80", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "81", sub := "a", ctx := "anexo" }, { act := "DL 16-A/2021", art := "78", sub := "b", ctx := "anexo" }, { act := "DL 16-A/2021", art := "81", sub := "b", ctx := "anexo" }, { act := "DL 16-A/2021", art := "82", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "84", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "93", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "76", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "94", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "66", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "95", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "96", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "97", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DR 37/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "98", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "29", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "34", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "99", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "100", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "101", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "34", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "32", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "102", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "32", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "103", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "104", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 16-A/2021", art := "66", sub := "", ctx := "anexo" }, { act := "DL 16-A/2021", art := "45", sub := "", ctx := "anexo" }, { act := "DL 220/2006", art := "82", sub := "n3", ctx := "" }, { act := "DL 329/1993", art := "38-A", sub := "", ctx := "" }, { act := "DL 16-A/2021", art := "36", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "105", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "106", status := .inForce, vigor := "2021-02-25", refs := [{ act := "DL 261/1991", art := "95", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "107", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "108", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "109", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "110", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "111", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "112", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "113", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "114", status := .inForce, vigor := "2021-02-25", refs := [] },
    { ctx := "anexo", label := "115", status := .inForce, vigor := "2021-02-25", refs := [] }
] }

/-- Lei 7/2021: Lei n.º 7/2021 - Diário da República n.º 40/2021, Série I de 2021-02-26 -/
def a266409 : Act := { key := "Lei 7/2021", title := "Lei n.º 7/2021 - Diário da República n.º 40/2021, Série I de 2021-02-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-02-26", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-02-26", refs := [] }
] }

end PtLaw.Acts