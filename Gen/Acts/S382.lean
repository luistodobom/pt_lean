import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 347/1980: Portaria n.º 347/80 - Diário da República n.º 143/1980, Série I de 1980-06-24. -/
def a136012 : Act := { key := "Portaria 347/1980", title := "Portaria n.º 347/80 - Diário da República n.º 143/1980, Série I de 1980-06-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "6", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "41", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "65", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "66", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1980-06-24", refs := [{ act := "Portaria 347/1980", art := "66", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1980-06-24", refs := [] }
] }

/-- DL 197/1980: Decreto-Lei n.º 197/80 - Diário da República n.º 143/1980, Série I de 1980-06-24. -/
def a136015 : Act := { key := "DL 197/1980", title := "Decreto-Lei n.º 197/80 - Diário da República n.º 143/1980, Série I de 1980-06-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-06-24", refs := [{ act := "DL 78/1987", art := "160", sub := "", ctx := "" }, { act := "DL 78/1987", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-06-24", refs := [{ act := "DL 197/1980", art := "3", sub := "a", ctx := "decreto" }, { act := "DL 197/1980", art := "3", sub := "c", ctx := "decreto" }, { act := "DL 197/1980", art := "3", sub := "d", ctx := "decreto" }, { act := "DL 197/1980", art := "3", sub := "e", ctx := "decreto" }, { act := "DL 197/1980", art := "3", sub := "f", ctx := "decreto" }, { act := "DL 197/1980", art := "3", sub := "g", ctx := "decreto" }, { act := "DL 197/1980", art := "3", sub := "h", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-06-24", refs := [] }
] }

/-- DL 199/1980: Decreto-Lei n.º 199/80 - Diário da República n.º 143/1980, Série I de 1980-06-24. -/
def a136016 : Act := { key := "DL 199/1980", title := "Decreto-Lei n.º 199/80 - Diário da República n.º 143/1980, Série I de 1980-06-24.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1980-06-24", refs := [] }
] }

/-- DL 200-E/1980: Decreto-Lei n.º 200-E/80 - Diário da República n.º 143/1980, 1º Suplemento, Série I de 1980-06-24. -/
def a136017 : Act := { key := "DL 200-E/1980", title := "Decreto-Lei n.º 200-E/80 - Diário da República n.º 143/1980, 1º Suplemento, Série I de 1980-06-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-06-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-06-24", refs := [] }
] }

/-- DL 200-I/1980: Decreto-Lei n.º 200-I/80 - Diário da República n.º 143/1980, 1º Suplemento, Série I de 1980-06-24. -/
def a136018 : Act := { key := "DL 200-I/1980", title := "Decreto-Lei n.º 200-I/80 - Diário da República n.º 143/1980, 1º Suplemento, Série I de 1980-06-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-06-24", refs := [{ act := "DL 633/1970", art := "3", sub := "", ctx := "" }] }
] }

/-- DL 201/1980: Decreto-Lei n.º 201/80 - Diário da República n.º 144/1980, Série I de 1980-06-25. -/
def a136020 : Act := { key := "DL 201/1980", title := "Decreto-Lei n.º 201/80 - Diário da República n.º 144/1980, Série I de 1980-06-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-06-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-06-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-06-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-06-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-06-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1980-06-25", refs := [] }
] }

/-- Decreto 38/1980: Decreto n.º 38/80 - Diário da República n.º 144/1980, Série I de 1980-06-25. -/
def a136023 : Act := { key := "Decreto 38/1980", title := "Decreto n.º 38/80 - Diário da República n.º 144/1980, Série I de 1980-06-25.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-06-25", refs := [] }
] }

/-- Decreto 39/1980: Decreto n.º 39/80 - Diário da República n.º 145/1980, Série I de 1980-06-26. -/
def a136025 : Act := { key := "Decreto 39/1980", title := "Decreto n.º 39/80 - Diário da República n.º 145/1980, Série I de 1980-06-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-06-26", refs := [] }
] }

/-- Decreto 40/1980: Decreto n.º 40/80 - Diário da República n.º 145/1980, Série I de 1980-06-26. -/
def a136026 : Act := { key := "Decreto 40/1980", title := "Decreto n.º 40/80 - Diário da República n.º 145/1980, Série I de 1980-06-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-06-26", refs := [{ act := "Decreto 40/1980", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 40/1980", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1980-06-26", refs := [] }
] }

/-- DR 22/1980: Decreto Regulamentar n.º 22/80 - Diário da República n.º 145/1980, Série I de 1980-06-26. -/
def a136027 : Act := { key := "DR 22/1980", title := "Decreto Regulamentar n.º 22/80 - Diário da República n.º 145/1980, Série I de 1980-06-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "162", status := .inForce, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "163", status := .inForce, vigor := "1980-06-26", refs := [{ act := "DR 22/1980", art := "42", sub := "n3", ctx := "decreto" }, { act := "DR 22/1980", art := "42", sub := "n4", ctx := "decreto" }, { act := "DR 22/1980", art := "145", sub := "", ctx := "decreto" }] }
] }

/-- DL 202/1980: Decreto-Lei n.º 202/80 - Diário da República n.º 145/1980, Série I de 1980-06-26. -/
def a136028 : Act := { key := "DL 202/1980", title := "Decreto-Lei n.º 202/80 - Diário da República n.º 145/1980, Série I de 1980-06-26.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-06-26", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-06-26", refs := [] }
] }

/-- Portaria 351/1980: Portaria n.º 351/80 - Diário da República n.º 145/1980, Série I de 1980-06-26. -/
def a136029 : Act := { key := "Portaria 351/1980", title := "Portaria n.º 351/80 - Diário da República n.º 145/1980, Série I de 1980-06-26.", articles := [
    { ctx := "decreto", label := "173", status := .inForce, vigor := "1980-06-26", refs := [] }
] }

/-- DL 203/1980: Decreto-Lei n.º 203/80 - Diário da República n.º 145/1980, Série I de 1980-06-26. -/
def a136036 : Act := { key := "DL 203/1980", title := "Decreto-Lei n.º 203/80 - Diário da República n.º 145/1980, Série I de 1980-06-26.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1980-06-26", refs := [] }
] }

/-- Lei 12/1980: Lei n.º 12/80 - Diário da República n.º 146/1980, Série I de 1980-06-27. -/
def a136040 : Act := { key := "Lei 12/1980", title := "Lei n.º 12/80 - Diário da República n.º 146/1980, Série I de 1980-06-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-27", refs := [] }
] }

/-- Lei 13/1980: Lei n.º 13/80 - Diário da República n.º 146/1980, Série I de 1980-06-27. -/
def a136041 : Act := { key := "Lei 13/1980", title := "Lei n.º 13/80 - Diário da República n.º 146/1980, Série I de 1980-06-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-27", refs := [] }
] }

/-- Lei 14/1980: Lei n.º 14/80 - Diário da República n.º 146/1980, Série I de 1980-06-27. -/
def a136042 : Act := { key := "Lei 14/1980", title := "Lei n.º 14/80 - Diário da República n.º 146/1980, Série I de 1980-06-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-27", refs := [] }
] }

/-- Portaria 354/1980: Portaria n.º 354/80 - Diário da República n.º 146/1980, Série I de 1980-06-27. -/
def a136046 : Act := { key := "Portaria 354/1980", title := "Portaria n.º 354/80 - Diário da República n.º 146/1980, Série I de 1980-06-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-27", refs := [] }
] }

/-- Portaria 355/1980: Portaria n.º 355/80 - Diário da República n.º 146/1980, Série I de 1980-06-27. -/
def a136047 : Act := { key := "Portaria 355/1980", title := "Portaria n.º 355/80 - Diário da República n.º 146/1980, Série I de 1980-06-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-27", refs := [] }
] }

/-- DL 204/1980: Decreto-Lei n.º 204/80 - Diário da República n.º 147/1980, Série I de 1980-06-28. -/
def a136053 : Act := { key := "DL 204/1980", title := "Decreto-Lei n.º 204/80 - Diário da República n.º 147/1980, Série I de 1980-06-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1980-06-28", refs := [{ act := "DL 204/1980", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1980-06-28", refs := [{ act := "DL 302/1970", art := "3", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1980-06-28", refs := [{ act := "DL 204/1980", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1980-06-28", refs := [] }
] }

/-- DL 204-A/1980: Decreto-Lei n.º 204-A/80 - Diário da República n.º 147/1980, 1º Suplemento, Série I de 1980-06-28. -/
def a136054 : Act := { key := "DL 204-A/1980", title := "Decreto-Lei n.º 204-A/80 - Diário da República n.º 147/1980, 1º Suplemento, Série I de 1980-06-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-06-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-06-28", refs := [] }
] }

/-- DL 205/1980: Decreto-Lei n.º 205/80 - Diário da República n.º 148/1980, Série I de 1980-06-30. -/
def a136058 : Act := { key := "DL 205/1980", title := "Decreto-Lei n.º 205/80 - Diário da República n.º 148/1980, Série I de 1980-06-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-06-30", refs := [] }
] }

/-- DL 206/1980: Decreto-Lei n.º 206/80 - Diário da República n.º 148/1980, Série I de 1980-06-30. -/
def a136059 : Act := { key := "DL 206/1980", title := "Decreto-Lei n.º 206/80 - Diário da República n.º 148/1980, Série I de 1980-06-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-06-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-06-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-06-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-06-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-06-30", refs := [] }
] }

/-- Lei 15/1980: Lei n.º 15/80 - Diário da República n.º 148/1980, Série I de 1980-06-30. -/
def a136060 : Act := { key := "Lei 15/1980", title := "Lei n.º 15/80 - Diário da República n.º 148/1980, Série I de 1980-06-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-06-30", refs := [{ act := "Lei 15/1980", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-06-30", refs := [] }
] }

/-- DL 207/1980: Decreto-Lei n.º 207/80 - Diário da República n.º 149/1980, Série I de 1980-07-01. -/
def a136063 : Act := { key := "DL 207/1980", title := "Decreto-Lei n.º 207/80 - Diário da República n.º 149/1980, Série I de 1980-07-01.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-07-01", refs := [] },
    { ctx := "decreto", label := "1038", status := .inForce, vigor := "1980-07-01", refs := [{ act := "DL 207/1980", art := "825", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "1407", status := .inForce, vigor := "1980-07-01", refs := [] }
] }

/-- DL 208/1980: Decreto-Lei n.º 208/80 - Diário da República n.º 149/1980, Série I de 1980-07-01. -/
def a136064 : Act := { key := "DL 208/1980", title := "Decreto-Lei n.º 208/80 - Diário da República n.º 149/1980, Série I de 1980-07-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-01", refs := [] }
] }

/-- DL 209/1980: Decreto-Lei n.º 209/80 - Diário da República n.º 149/1980, Série I de 1980-07-01. -/
def a136065 : Act := { key := "DL 209/1980", title := "Decreto-Lei n.º 209/80 - Diário da República n.º 149/1980, Série I de 1980-07-01.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1980-07-01", refs := [] }
] }

/-- Lei 16/1980: Lei n.º 16/80 - Diário da República n.º 149/1980, Série I de 1980-07-01. -/
def a136067 : Act := { key := "Lei 16/1980", title := "Lei n.º 16/80 - Diário da República n.º 149/1980, Série I de 1980-07-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-01", refs := [{ act := "Lei 16/1980", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-01", refs := [{ act := "Lei 16/1980", art := "4", sub := "", ctx := "decreto" }, { act := "Lei 16/1980", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-07-01", refs := [{ act := "Lei 16/1980", art := "4", sub := "a", ctx := "decreto" }, { act := "Lei 16/1980", art := "4", sub := "b", ctx := "decreto" }, { act := "Lei 16/1980", art := "4", sub := "c", ctx := "decreto" }, { act := "Lei 16/1980", art := "4", sub := "i", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1980-07-01", refs := [{ act := "Lei 16/1980", art := "4", sub := "a", ctx := "decreto" }, { act := "Lei 16/1980", art := "4", sub := "b", ctx := "decreto" }, { act := "Lei 16/1980", art := "4", sub := "c", ctx := "decreto" }, { act := "DL 284/1976", art := "53", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-07-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1980-07-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1980-07-01", refs := [{ act := "Lei 16/1980", art := "2", sub := "", ctx := "decreto" }, { act := "DL 462/1979", art := "3", sub := "", ctx := "" }, { act := "DL 462/1979", art := "4", sub := "", ctx := "" }] }
] }

/-- Portaria 359/1980: Portaria n.º 359/80 - Diário da República n.º 149/1980, Série I de 1980-07-01. -/
def a136068 : Act := { key := "Portaria 359/1980", title := "Portaria n.º 359/80 - Diário da República n.º 149/1980, Série I de 1980-07-01.", articles := [
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1980-07-01", refs := [] }
] }

/-- DRR 27/1980/A: Decreto Regulamentar Regional n.º 27/80/A - Diário da República n.º 151/1980, Série I de 1980-07-03. -/
def a136102 : Act := { key := "DRR 27/1980/A", title := "Decreto Regulamentar Regional n.º 27/80/A - Diário da República n.º 151/1980, Série I de 1980-07-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-03", refs := [] }
] }

/-- DRR 28/1980/A: Decreto Regulamentar Regional n.º 28/80/A - Diário da República n.º 151/1980, Série I de 1980-07-03. -/
def a136103 : Act := { key := "DRR 28/1980/A", title := "Decreto Regulamentar Regional n.º 28/80/A - Diário da República n.º 151/1980, Série I de 1980-07-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1980-07-03", refs := [] }
] }

/-- Decreto 41/1980: Decreto n.º 41/80 - Diário da República n.º 151/1980, Série I de 1980-07-03. -/
def a136104 : Act := { key := "Decreto 41/1980", title := "Decreto n.º 41/80 - Diário da República n.º 151/1980, Série I de 1980-07-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-07-03", refs := [] }
] }

/-- DN 197/1980: Despacho Normativo n.º 197/80 - Diário da República n.º 151/1980, Série I de 1980-07-03. -/
def a136124 : Act := { key := "DN 197/1980", title := "Despacho Normativo n.º 197/80 - Diário da República n.º 151/1980, Série I de 1980-07-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-03", refs := [{ act := "DL 762/1974", art := "11", sub := "c", ctx := "" }, { act := "DL 759/1975", art := "7", sub := "n2/f", ctx := "" }, { act := "DL 423/1977", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-03", refs := [{ act := "DN 197/1980", art := "3", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-03", refs := [] }
] }

/-- Portaria 373/1980: Portaria n.º 373/80 - Diário da República n.º 152/1980, Série I de 1980-07-04. -/
def a136138 : Act := { key := "Portaria 373/1980", title := "Portaria n.º 373/80 - Diário da República n.º 152/1980, Série I de 1980-07-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1980-07-04", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1980-07-04", refs := [] }
] }

/-- DL 210/1980: Decreto-Lei n.º 210/80 - Diário da República n.º 153/1980, Série I de 1980-07-05. -/
def a136139 : Act := { key := "DL 210/1980", title := "Decreto-Lei n.º 210/80 - Diário da República n.º 153/1980, Série I de 1980-07-05.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1980-07-05", refs := [] }
] }

/-- DL 211/1980: Decreto-Lei n.º 211/80 - Diário da República n.º 153/1980, Série I de 1980-07-05. -/
def a136140 : Act := { key := "DL 211/1980", title := "Decreto-Lei n.º 211/80 - Diário da República n.º 153/1980, Série I de 1980-07-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-05", refs := [{ act := "DL 214/1979", art := "21", sub := "n2", ctx := "" }, { act := "DL 211/1980", art := "1", sub := "", ctx := "decreto" }, { act := "DL 211/1980", art := "4", sub := "", ctx := "decreto" }, { act := "DL 211/1980", art := "1", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-05", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1980-07-05", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1980-07-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-05", refs := [{ act := "DL 263/1977", art := "12", sub := "n1", ctx := "" }, { act := "DL 214/1979", art := "32", sub := "n1", ctx := "" }, { act := "DL 111/1976", art := "1", sub := "", ctx := "" }] }
] }

/-- Decreto 42/1980: Decreto n.º 42/80 - Diário da República n.º 154/1980, Série I de 1980-07-07. -/
def a136150 : Act := { key := "Decreto 42/1980", title := "Decreto n.º 42/80 - Diário da República n.º 154/1980, Série I de 1980-07-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-07", refs := [] },
    { ctx := "decreto", label := "150", status := .inForce, vigor := "1980-07-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-07", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1980-07-07", refs := [] },
    { ctx := "decreto", label := "174", status := .inForce, vigor := "1980-07-07", refs := [] }
] }

/-- DRR 29/1980/A: DECRETO REGULAMENTAR REGIONAL n.º 29/80/A - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 155, de 08.07.1980, Pág. 2840 -/
def a136156 : Act := { key := "DRR 29/1980/A", title := "DECRETO REGULAMENTAR REGIONAL n.º 29/80/A - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 155, de 08.07.1980, Pág. 2840", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-08", refs := [] }
] }

/-- Decreto 43/1980: Decreto n.º 43/80 - Diário da República n.º 155/1980, Série I de 1980-07-08. -/
def a136157 : Act := { key := "Decreto 43/1980", title := "Decreto n.º 43/80 - Diário da República n.º 155/1980, Série I de 1980-07-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-08", refs := [] }
] }

/-- DRR 5/1980/M: Decreto Regulamentar Regional n.º 5/80/M - Diário da República n.º 155/1980, Série I de 1980-07-08. -/
def a136159 : Act := { key := "DRR 5/1980/M", title := "Decreto Regulamentar Regional n.º 5/80/M - Diário da República n.º 155/1980, Série I de 1980-07-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-08", refs := [{ act := "DRg 8/1978/M", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-08", refs := [{ act := "DRg 8/1978/M", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-08", refs := [{ act := "DRR 5/1980/M", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-07-08", refs := [] }
] }

/-- DR 23/1980: Decreto Regulamentar n.º 23/80 - Diário da República n.º 155/1980, Série I de 1980-07-08. -/
def a136179 : Act := { key := "DR 23/1980", title := "Decreto Regulamentar n.º 23/80 - Diário da República n.º 155/1980, Série I de 1980-07-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-08", refs := [{ act := "DR 23/1980", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 212/1980: Decreto-Lei n.º 212/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136185 : Act := { key := "DL 212/1980", title := "Decreto-Lei n.º 212/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-09", refs := [] }
] }

/-- DL 213/1980: Decreto-Lei n.º 213/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136186 : Act := { key := "DL 213/1980", title := "Decreto-Lei n.º 213/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "5-A", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-09", refs := [] }
] }

/-- DL 214/1980: Decreto-Lei n.º 214/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136187 : Act := { key := "DL 214/1980", title := "Decreto-Lei n.º 214/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-09", refs := [] }
] }

/-- DL 215/1980: Decreto-Lei n.º 215/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136188 : Act := { key := "DL 215/1980", title := "Decreto-Lei n.º 215/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 125/1979", art := "11", sub := "", ctx := "" }, { act := "DL 125/1979", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 215/1980", art := "1", sub := "n1/a", ctx := "decreto" }, { act := "DL 215/1980", art := "1", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 125/1979", art := "13", sub := "", ctx := "" }, { act := "DL 215/1980", art := "1", sub := "n1/e", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 215/1980", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 215/1980", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 215/1980", art := "1", sub := "n1/e", ctx := "decreto" }] }
] }

/-- DL 216/1980: Decreto-Lei n.º 216/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136189 : Act := { key := "DL 216/1980", title := "Decreto-Lei n.º 216/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-09", refs := [] }
] }

/-- DL 217/1980: Decreto-Lei n.º 217/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136190 : Act := { key := "DL 217/1980", title := "Decreto-Lei n.º 217/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 217/1980", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 342/1978", art := "1", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 15/1979", art := "13", sub := "", ctx := "" }, { act := "DL 15/1979", art := "14", sub := "", ctx := "" }, { act := "DL 15/1979", art := "15", sub := "", ctx := "" }, { act := "DL 217/1980", art := "2", sub := "d", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 217/1980", art := "32", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 217/1980", art := "32", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 217/1980", art := "2", sub := "", ctx := "decreto" }, { act := "DL 217/1980", art := "3", sub := "", ctx := "decreto" }, { act := "DL 217/1980", art := "5", sub := "", ctx := "decreto" }, { act := "DL 217/1980", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-07-09", refs := [{ act := "DL 260-A/1975", art := "8", sub := "", ctx := "" }] }
] }

/-- Decreto 44/1980: Decreto n.º 44/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136198 : Act := { key := "Decreto 44/1980", title := "Decreto n.º 44/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-09", refs := [] }
] }

/-- DR 24/1980: Decreto Regulamentar n.º 24/80 - Diário da República n.º 156/1980, Série I de 1980-07-09. -/
def a136199 : Act := { key := "DR 24/1980", title := "Decreto Regulamentar n.º 24/80 - Diário da República n.º 156/1980, Série I de 1980-07-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-07-09", refs := [{ act := "Lei 11/1979", art := "3", sub := "", ctx := "" }] }
] }

/-- DR 26/1980: Decreto Regulamentar n.º 26/80 - Diário da República n.º 157/1980, Série I de 1980-07-10. -/
def a136201 : Act := { key := "DR 26/1980", title := "Decreto Regulamentar n.º 26/80 - Diário da República n.º 157/1980, Série I de 1980-07-10.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-07-10", refs := [] }
] }

/-- DR 27/1980: Decreto Regulamentar n.º 27/80 - Diário da República n.º 157/1980, Série I de 1980-07-10. -/
def a136202 : Act := { key := "DR 27/1980", title := "Decreto Regulamentar n.º 27/80 - Diário da República n.º 157/1980, Série I de 1980-07-10.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-07-10", refs := [] }
] }

/-- DL 218/1980: Decreto-Lei n.º 218/80 - Diário da República n.º 157/1980, Série I de 1980-07-10. -/
def a136211 : Act := { key := "DL 218/1980", title := "Decreto-Lei n.º 218/80 - Diário da República n.º 157/1980, Série I de 1980-07-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1980-07-10", refs := [] }
] }

/-- DR 25/1980: Decreto Regulamentar n.º 25/80 - Diário da República n.º 157/1980, Série I de 1980-07-10. -/
def a136217 : Act := { key := "DR 25/1980", title := "Decreto Regulamentar n.º 25/80 - Diário da República n.º 157/1980, Série I de 1980-07-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-07-10", refs := [{ act := "DR 25/1980", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1980-07-10", refs := [{ act := "DR 25/1980", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1980-07-10", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1980-07-10", refs := [] }
] }

/-- DL 219/1980: Decreto-Lei n.º 219/80 - Diário da República n.º 158/1980, Série I de 1980-07-11. -/
def a136224 : Act := { key := "DL 219/1980", title := "Decreto-Lei n.º 219/80 - Diário da República n.º 158/1980, Série I de 1980-07-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-07-11", refs := [] }
] }

/-- DL 220/1980: Decreto-Lei n.º 220/80 - Diário da República n.º 158/1980, Série I de 1980-07-11. -/
def a136225 : Act := { key := "DL 220/1980", title := "Decreto-Lei n.º 220/80 - Diário da República n.º 158/1980, Série I de 1980-07-11.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1980-07-11", refs := [] }
] }

/-- DL 221/1980: Decreto-Lei n.º 221/80 - Diário da República n.º 158/1980, Série I de 1980-07-11. -/
def a136226 : Act := { key := "DL 221/1980", title := "Decreto-Lei n.º 221/80 - Diário da República n.º 158/1980, Série I de 1980-07-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-11", refs := [{ act := "DL 221/1980", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-11", refs := [{ act := "DL 221/1980", art := "3", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-11", refs := [] }
] }

/-- Portaria 398/1980: Portaria n.º 398/80 - Diário da República n.º 158/1980, Série I de 1980-07-11. -/
def a136228 : Act := { key := "Portaria 398/1980", title := "Portaria n.º 398/80 - Diário da República n.º 158/1980, Série I de 1980-07-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-11", refs := [] }
] }

/-- Decreto 45/1980: Decreto n.º 45/80 - Diário da República n.º 159/1980, Série I de 1980-07-12. -/
def a136230 : Act := { key := "Decreto 45/1980", title := "Decreto n.º 45/80 - Diário da República n.º 159/1980, Série I de 1980-07-12.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-12", refs := [{ act := "Decreto 45/1980", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 45/1980", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1980-07-12", refs := [{ act := "Decreto 45/1980", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1980-07-12", refs := [] }
] }

/-- DL 222/1980: Decreto-Lei n.º 222/80 - Diário da República n.º 159/1980, Série I de 1980-07-12. -/
def a136231 : Act := { key := "DL 222/1980", title := "Decreto-Lei n.º 222/80 - Diário da República n.º 159/1980, Série I de 1980-07-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1980-07-12", refs := [] }
] }

/-- DL 223/1980: Decreto-Lei n.º 223/80 - Diário da República n.º 159/1980, Série I de 1980-07-12. -/
def a136232 : Act := { key := "DL 223/1980", title := "Decreto-Lei n.º 223/80 - Diário da República n.º 159/1980, Série I de 1980-07-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1980-07-12", refs := [] }
] }

/-- DL 224/1980: Decreto-Lei n.º 224/80 - Diário da República n.º 159/1980, Série I de 1980-07-12. -/
def a136233 : Act := { key := "DL 224/1980", title := "Decreto-Lei n.º 224/80 - Diário da República n.º 159/1980, Série I de 1980-07-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1980-07-12", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1980-07-12", refs := [] }
] }

end PtLaw.Acts