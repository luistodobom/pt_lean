import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 229-A/2018: Portaria n.º 229-A/2018  - Diário da República n.º 156/2018, 1º Suplemento, Série I de 2018-08-14 -/
def a5107 : Act := { key := "Portaria 229-A/2018", title := "Portaria n.º 229-A/2018  - Diário da República n.º 156/2018, 1º Suplemento, Série I de 2018-08-14", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "7", sub := "n4/c", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 51/2012", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "19", sub := "", ctx := "" }, { act := "DL 55/2018", art := "12", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "14", sub := "", ctx := "" }, { act := "DL 55/2018", art := "19", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "15", sub := "", ctx := "" }, { act := "Portaria 229-A/2018", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2025-03-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "44", sub := "n8", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "6", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "21", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "23", sub := "", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "29", sub := "", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "30", sub := "", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "31", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "23", sub := "n1", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "39", sub := "", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "40", sub := "", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "41", sub := "", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2018-08-15", refs := [{ act := "Lei 51/2012", art := "21", sub := "n4/b", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "33", sub := "", ctx := "decreto" }, { act := "Portaria 229-A/2018", art := "35", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "23", sub := "n2/b/iv", ctx := "" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2018-08-15", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "46", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 229-A/2018", art := "46", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 256/2018: Portaria n.º 256/2018  - Diário da República n.º 174/2018, Série I de 2018-09-10 -/
def a5108 : Act := { key := "Portaria 256/2018", title := "Portaria n.º 256/2018  - Diário da República n.º 174/2018, Série I de 2018-09-10", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2025-01-03", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2025-01-03", refs := [] }
] }

/-- Portaria 267/2018: Portaria n.º 267/2018  - Diário da República n.º 182/2018, Série I de 2018-09-20 -/
def a5109 : Act := { key := "Portaria 267/2018", title := "Portaria n.º 267/2018  - Diário da República n.º 182/2018, Série I de 2018-09-20", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 78/1987", art := "311", sub := "n1", ctx := "" }, { act := "DL 78/1987", art := "386", sub := "", ctx := "" }, { act := "DL 78/1987", art := "391-C", sub := "", ctx := "" }, { act := "DL 78/1987", art := "396", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "18", status := .inForce, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 105/2018: Portaria n.º 105/2018  - Diário da República n.º 76/2018, Série I de 2018-04-18 -/
def a5110 : Act := { key := "Portaria 105/2018", title := "Portaria n.º 105/2018  - Diário da República n.º 76/2018, Série I de 2018-04-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 202/2004", art := "92", sub := "", ctx := "" }, { act := "DL 202/2004", art := "106", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 105/2018", art := "1", sub := "", ctx := "decreto" }, { act := "DL 202/2004", art := "91", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2020-06-01", refs := [{ act := "Portaria 105/2018", art := "3", sub := "", ctx := "decreto" }, { act := "DL 202/2004", art := "89", sub := "n1/c/ii", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 264/2018: Portaria n.º 264/2018  - Diário da República n.º 179/2018, Série I de 2018-09-17 -/
def a5111 : Act := { key := "Portaria 264/2018", title := "Portaria n.º 264/2018  - Diário da República n.º 179/2018, Série I de 2018-09-17", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 7/2009", art := "275", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 68/2018: Portaria n.º 68/2018  - Diário da República n.º 48/2018, Série I de 2018-03-08 -/
def a5112 : Act := { key := "Portaria 68/2018", title := "Portaria n.º 68/2018  - Diário da República n.º 48/2018, Série I de 2018-03-08", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2018-10-17", refs := [{ act := "Portaria 68/2018", art := "1", sub := "a", ctx := "corpo" }, { act := "Portaria 68/2018", art := "1", sub := "d", ctx := "corpo" }, { act := "Portaria 68/2018", art := "1", sub := "e", ctx := "corpo" }, { act := "Portaria 68/2018", art := "1", sub := "h", ctx := "corpo" }, { act := "Portaria 68/2018", art := "1", sub := "b", ctx := "corpo" }, { act := "Portaria 68/2018", art := "1", sub := "g", ctx := "corpo" }, { act := "Portaria 68/2018", art := "1", sub := "c", ctx := "corpo" }, { act := "Portaria 68/2018", art := "1", sub := "f", ctx := "corpo" }, { act := "DL 246/2007", art := "4", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 68/2018", art := "1", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 303/2018: Portaria n.º 303/2018  - Diário da República n.º 227/2018, Série I de 2018-11-26 -/
def a5113 : Act := { key := "Portaria 303/2018", title := "Portaria n.º 303/2018  - Diário da República n.º 227/2018, Série I de 2018-11-26", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "2018-11-27", refs := [] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "17", status := .inForce, vigor := "2018-11-27", refs := [] },
    { ctx := "corpo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "21", status := .inForce, vigor := "2018-11-27", refs := [] },
    { ctx := "corpo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 145/2016", art := "8", sub := "", ctx := "" }, { act := "Portaria 301-B/2016", art := "2", sub := "", ctx := "" }] }
] }

/-- Portaria 300-A/2018: Portaria n.º 300-A/2018  - Diário da República n.º 225/2018, 1º Suplemento, Série I de 2018-11-22 -/
def a5114 : Act := { key := "Portaria 300-A/2018", title := "Portaria n.º 300-A/2018  - Diário da República n.º 225/2018, 1º Suplemento, Série I de 2018-11-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2019-09-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2019-09-25", refs := [{ act := "Portaria 300-A/2018", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2019-09-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2019-09-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2019-09-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2019-09-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2019-09-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 27/2016", art := "7", sub := "", ctx := "" }, { act := "DL 27/2016", art := "8", sub := "", ctx := "" }, { act := "DL 27/2016", art := "9", sub := "", ctx := "" }, { act := "DL 27/2016", art := "10", sub := "", ctx := "" }, { act := "Portaria 300-A/2018", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 27/2016", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 301-A/2018: Portaria n.º 301-A/2018  - Diário da República n.º 226/2018, 1º Suplemento, Série I de 2018-11-23 -/
def a5115 : Act := { key := "Portaria 301-A/2018", title := "Portaria n.º 301-A/2018  - Diário da República n.º 226/2018, 1º Suplemento, Série I de 2018-11-23", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2-A", status := .inForce, vigor := "2022-02-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 311/2018: Portaria n.º 311/2018  - Diário da República n.º 233/2018, Série I de 2018-12-04 -/
def a5116 : Act := { key := "Portaria 311/2018", title := "Portaria n.º 311/2018  - Diário da República n.º 233/2018, Série I de 2018-12-04", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2020-12-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2020-12-18", refs := [{ act := "Portaria 311/2018", art := "5", sub := "n1/c", ctx := "decreto" }, { act := "Portaria 311/2018", art := "5", sub := "n1/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2020-12-18", refs := [{ act := "Portaria 311/2018", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2020-12-18", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2020-12-18", refs := [{ act := "Portaria 311/2018", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2020-12-18", refs := [{ act := "Portaria 311/2018", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2020-12-18", refs := [{ act := "Portaria 311/2018", art := "5", sub := "c", ctx := "decreto" }, { act := "Portaria 311/2018", art := "5", sub := "d", ctx := "decreto" }, { act := "Portaria 311/2018", art := "5", sub := "e", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2026-08-26", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2020-12-18", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2020-12-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 298/2018: Portaria n.º 298/2018  - Diário da República n.º 222/2018, Série I de 2018-11-19 -/
def a5117 : Act := { key := "Portaria 298/2018", title := "Portaria n.º 298/2018  - Diário da República n.º 222/2018, Série I de 2018-11-19", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "2018-11-20", refs := [{ act := "Lei 52/2015", art := "16", sub := "b", ctx := "" }, { act := "Lei 52/2015", art := "16", sub := "c", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2018-11-20", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2018-11-20", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "2018-11-20", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "2018-11-20", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "2018-11-20", refs := [{ act := "Portaria 298/2018", art := "8", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "2018-11-20", refs := [{ act := "Portaria 298/2018", art := "3", sub := "n2", ctx := "corpo" }] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "2018-11-20", refs := [{ act := "Portaria 298/2018", art := "6", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "2018-11-20", refs := [] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "2018-11-20", refs := [] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "2018-11-24", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "2018-11-20", refs := [{ act := "Portaria 298/2018", art := "7", sub := "n1", ctx := "corpo" }, { act := "Portaria 298/2018", art := "7", sub := "n2", ctx := "corpo" }, { act := "Portaria 298/2018", art := "7", sub := "n3", ctx := "corpo" }] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 314-A/2018: Portaria n.º 314-A/2018  - Diário da República n.º 236/2018, 1º Suplemento, Série I de 2018-12-07 -/
def a5118 : Act := { key := "Portaria 314-A/2018", title := "Portaria n.º 314-A/2018  - Diário da República n.º 236/2018, 1º Suplemento, Série I de 2018-12-07", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 314-A/2018", art := "4", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2018-12-15", refs := [{ act := "DL 97/2015", art := "10", sub := "n1", ctx := "" }, { act := "DL 97/2015", art := "10", sub := "n5", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2018-12-15", refs := [{ act := "Portaria 195-C/2015", art := "16", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 195-C/2015", art := "17", sub := "", ctx := "" }, { act := "Portaria 195-C/2015", art := "20", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "4-A", status := .inForce, vigor := "2018-12-15", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 268/2018: Portaria n.º 268/2018  - Diário da República n.º 183/2018, Série I de 2018-09-21 -/
def a5119 : Act := { key := "Portaria 268/2018", title := "Portaria n.º 268/2018  - Diário da República n.º 183/2018, Série I de 2018-09-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2018-12-31", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 328-A/2018: Portaria n.º 328-A/2018  - Diário da República n.º 244/2018, 1º Suplemento, Série I de 2018-12-19 -/
def a5120 : Act := { key := "Portaria 328-A/2018", title := "Portaria n.º 328-A/2018  - Diário da República n.º 244/2018, 1º Suplemento, Série I de 2018-12-19", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-07-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-07-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-07-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-07-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-07-01", refs := [] }
] }

/-- Portaria 290/2018: Portaria n.º 290/2018  - Diário da República n.º 207/2018, Série I de 2018-10-26 -/
def a5121 : Act := { key := "Portaria 290/2018", title := "Portaria n.º 290/2018  - Diário da República n.º 207/2018, Série I de 2018-10-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 159/2014", art := "3", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2019-01-03", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2019-01-03", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 290/2018", art := "12", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2019-01-03", refs := [{ act := "Portaria 290/2018", art := "7", sub := "n3", ctx := "anexo" }, { act := "Portaria 290/2018", art := "6", sub := "c", ctx := "anexo" }, { act := "Portaria 290/2018", art := "6", sub := "d", ctx := "anexo" }, { act := "Portaria 290/2018", art := "6", sub := "e", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 290/2018", art := "7", sub := "n1", ctx := "anexo" }, { act := "Portaria 290/2018", art := "5", sub := "", ctx := "anexo" }, { act := "Portaria 290/2018", art := "6", sub := "", ctx := "anexo" }, { act := "DL 159/2014", art := "11", sub := "n3", ctx := "" }, { act := "DL 159/2014", art := "20", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 159/2014", art := "11", sub := "", ctx := "" }, { act := "DL 159/2014", art := "21", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 290/2018", art := "8", sub := "n1/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 159/2014", art := "24", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 290/2018", art := "7", sub := "n1", ctx := "anexo" }, { act := "Portaria 290/2018", art := "6", sub := "n1/a", ctx := "anexo" }, { act := "Portaria 290/2018", art := "6", sub := "n1/c", ctx := "anexo" }, { act := "Portaria 290/2018", art := "13", sub := "n1/a", ctx := "anexo" }, { act := "Portaria 290/2018", art := "8", sub := "n1/a", ctx := "anexo" }, { act := "DL 159/2014", art := "26", sub := "", ctx := "" }, { act := "DL 195/2012", art := "12", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 40/2018: Portaria n.º 40/2018  - Diário da República n.º 22/2018, Série I de 2018-01-31 -/
def a5122 : Act := { key := "Portaria 40/2018", title := "Portaria n.º 40/2018  - Diário da República n.º 22/2018, Série I de 2018-01-31", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2021-02-13", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2021-02-13", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2021-02-13", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2021-02-13", refs := [] }
] }

/-- Portaria 25/2018: Portaria n.º 25/2018  - Diário da República n.º 13/2018, Série I de 2018-01-18 -/
def a5123 : Act := { key := "Portaria 25/2018", title := "Portaria n.º 25/2018  - Diário da República n.º 13/2018, Série I de 2018-01-18", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2020-02-05", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2020-02-05", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2020-02-05", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2020-02-05", refs := [] }
] }

/-- Portaria 113/2018: Portaria n.º 113/2018  - Diário da República n.º 83/2018, Série I de 2018-04-30 -/
def a5124 : Act := { key := "Portaria 113/2018", title := "Portaria n.º 113/2018  - Diário da República n.º 83/2018, Série I de 2018-04-30", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2024-02-02", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2024-02-02", refs := [] }
] }

/-- Portaria 337-C/2018: Portaria n.º 337-C/2018  - Diário da República n.º 251/2018, 1º Suplemento, Série I de 2018-12-31 -/
def a5125 : Act := { key := "Portaria 337-C/2018", title := "Portaria n.º 337-C/2018  - Diário da República n.º 251/2018, 1º Suplemento, Série I de 2018-12-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-12-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2019-04-03", refs := [{ act := "Portaria 337-C/2018", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 142/2004", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-12-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-12-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 328/2018: Portaria n.º 328/2018  - Diário da República n.º 244/2018, Série I de 2018-12-19 -/
def a5126 : Act := { key := "Portaria 328/2018", title := "Portaria n.º 328/2018  - Diário da República n.º 244/2018, Série I de 2018-12-19", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 23/2007", art := "61", sub := "n1/c", ctx := "" }, { act := "Lei 23/2007", art := "90", sub := "n1/c", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2022-01-29", refs := [{ act := "Lei 23/2007", art := "3", sub := "n1/a", ctx := "" }, { act := "Lei 23/2007", art := "3", sub := "n1/hh", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2022-01-29", refs := [{ act := "Portaria 328/2018", art := "4", sub := "n1/b", ctx := "corpo" }] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "2022-01-29", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "2022-01-29", refs := [{ act := "Lei 23/2007", art := "3", sub := "n1/a", ctx := "" }] },
    { ctx := "corpo", label := "5-A", status := .inForce, vigor := "2022-01-29", refs := [{ act := "Lei 23/2007", art := "3", sub := "n1/hh", ctx := "" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "2022-01-29", refs := [{ act := "Portaria 328/2018", art := "3", sub := "", ctx := "corpo" }, { act := "Lei 23/2007", art := "61", sub := "n1/c", ctx := "" }, { act := "Lei 23/2007", art := "90", sub := "n1/c", ctx := "" }] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "2022-01-29", refs := [] },
    { ctx := "corpo", label := "8-A", status := .inForce, vigor := "2022-01-29", refs := [{ act := "Portaria 328/2018", art := "4", sub := "n1/b", ctx := "corpo" }] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 232-A/2018: Portaria n.º 232-A/2018  - Diário da República n.º 159/2018, 1º Suplemento, Série I de 2018-08-20 -/
def a5127 : Act := { key := "Portaria 232-A/2018", title := "Portaria n.º 232-A/2018  - Diário da República n.º 159/2018, 1º Suplemento, Série I de 2018-08-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "7", sub := "n4/c", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 51/2012", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "19", sub := "", ctx := "" }, { act := "DL 55/2018", art := "12", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "14", sub := "", ctx := "" }, { act := "DL 55/2018", art := "19", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "15", sub := "", ctx := "" }, { act := "Portaria 232-A/2018", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2025-03-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 232-A/2018", art := "43", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "21", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 232-A/2018", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 232-A/2018", art := "23", sub := "", ctx := "decreto" }, { act := "Portaria 232-A/2018", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 232-A/2018", art := "23", sub := "n1", ctx := "decreto" }, { act := "Portaria 232-A/2018", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 51/2012", art := "21", sub := "n4/b", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 232-A/2018", art := "31", sub := "", ctx := "decreto" }, { act := "Portaria 232-A/2018", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "23", sub := "n2/b/iv", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 240/2018: Portaria n.º 240/2018  - Diário da República n.º 166/2018, Série I de 2018-08-29 -/
def a5128 : Act := { key := "Portaria 240/2018", title := "Portaria n.º 240/2018  - Diário da República n.º 166/2018, Série I de 2018-08-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 240/2018", art := "3", sub := "", ctx := "decreto" }, { act := "Portaria 240/2018", art := "1", sub := "", ctx := "decreto" }, { act := "Portaria 240/2018", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2019-05-30", refs := [{ act := "DL 5/2018", art := "8", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2019-05-30", refs := [{ act := "Lei 114/2017", art := "210", sub := "n2/a", ctx := "" }, { act := "Lei 114/2017", art := "210", sub := "n2/b", ctx := "" }, { act := "Portaria 240/2018", art := "2", sub := "n2", ctx := "" }, { act := "Portaria 240/2018", art := "2", sub := "n10", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2019-05-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2019-05-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 83/2018: Portaria n.º 83/2018  - Diário da República n.º 60/2018, Série I de 2018-03-26 -/
def a5129 : Act := { key := "Portaria 83/2018", title := "Portaria n.º 83/2018  - Diário da República n.º 60/2018, Série I de 2018-03-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 113/2014", art := "19", sub := "", ctx := "" }, { act := "DL 36/2014", art := "6", sub := "", ctx := "" }, { act := "DL 393-A/1999", art := "6", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "15", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "14", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "15", sub := "", ctx := "anexo" }, { act := "Portaria 83/2018", art := "14", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 296-A/1998", art := "20-A", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 296-A/1998", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 83/2018", art := "6", sub := "n5", ctx := "anexo" }, { act := "Portaria 83/2018", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2019-06-22", refs := [{ act := "DL 4/2015", art := "112", sub := "n2/a", ctx := "" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2019-06-22", refs := [{ act := "Portaria 83/2018", art := "28", sub := "", ctx := "anexo" }, { act := "DL 4/2015", art := "112", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2019-06-22", refs := [{ act := "Portaria 83/2018", art := "2", sub := "", ctx := "anexo" }, { act := "Portaria 83/2018", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 83/2018", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 490/2018: Portaria n.º 490/2018  - Diário da República n.º 188/2018, Série II de 2018-09-28 -/
def a5130 : Act := { key := "Portaria 490/2018", title := "Portaria n.º 490/2018  - Diário da República n.º 188/2018, Série II de 2018-09-28", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "4-A", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "2024-03-29", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "2024-03-29", refs := [] }
] }

/-- Portaria 39/2018: Portaria n.º 39/2018  - Diário da República n.º 22/2018, Série I de 2018-01-31 -/
def a5132 : Act := { key := "Portaria 39/2018", title := "Portaria n.º 39/2018  - Diário da República n.º 22/2018, Série I de 2018-01-31", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2024-10-09", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2024-10-09", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2024-10-09", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2024-10-09", refs := [] }
] }

/-- Portaria 295-A/2018: Portaria n.º 295-A/2018  - Diário da República n.º 211/2018, 1º Suplemento, Série I de 2018-11-02 -/
def a5133 : Act := { key := "Portaria 295-A/2018", title := "Portaria n.º 295-A/2018  - Diário da República n.º 211/2018, 1º Suplemento, Série I de 2018-11-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2023-06-22", refs := [{ act := "Portaria 169/2015", art := "10", sub := "", ctx := "" }, { act := "Portaria 169/2015", art := "10", sub := "n9", ctx := "" }, { act := "Portaria 169/2015", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-08-20", refs := [{ act := "Portaria 295-A/2018", art := "30-B", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 295-A/2018", art := "3", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 169/2015", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "30-A", status := .inForce, vigor := "2023-06-22", refs := [{ act := "Portaria 295-A/2018", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30-B", status := .inForce, vigor := "2023-06-22", refs := [{ act := "Portaria 295-A/2018", art := "30", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2023-06-22", refs := [{ act := "Portaria 295-A/2018", art := "30-B", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 295-A/2018", art := "25", sub := "n1/k", ctx := "" }, { act := "Portaria 295-A/2018", art := "25", sub := "n1/l", ctx := "" }, { act := "Portaria 295-A/2018", art := "36", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 295-A/2018", art := "33", sub := "n5", ctx := "decreto" }, { act := "Portaria 295-A/2018", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 295-A/2018", art := "33", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 295-A/2018", art := "33", sub := "n3", ctx := "decreto" }, { act := "Portaria 295-A/2018", art := "33", sub := "n4", ctx := "decreto" }, { act := "Portaria 295-A/2018", art := "25", sub := "n1/j", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "2023-06-22", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 37/2018: Portaria n.º 37/2018  - Diário da República n.º 20/2018, Série I de 2018-01-29 -/
def a5134 : Act := { key := "Portaria 37/2018", title := "Portaria n.º 37/2018  - Diário da República n.º 20/2018, Série I de 2018-01-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2019-10-08", refs := [{ act := "Lei 28/2006", art := "9-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 117/2017", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 28/2006", art := "9-A", sub := "n4", ctx := "" }, { act := "Lei 28/2006", art := "9-A", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 73/2018: Portaria n.º 73/2018  - Diário da República n.º 50/2018, Série I de 2018-03-12 -/
def a5135 : Act := { key := "Portaria 73/2018", title := "Portaria n.º 73/2018  - Diário da República n.º 50/2018, Série I de 2018-03-12", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2020-12-30", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2025-01-07", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "2025-01-07", refs := [{ act := "Portaria 73/2018", art := "3", sub := "n5", ctx := "corpo" }, { act := "Portaria 73/2018", art := "14", sub := "n2", ctx := "corpo" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "2025-01-07", refs := [] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "2025-01-07", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 73/2018", art := "8", sub := "n1", ctx := "corpo" }, { act := "Portaria 73/2018", art := "10", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "2025-01-07", refs := [{ act := "DL 83/2016", art := "10", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "2025-01-07", refs := [] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "2025-01-07", refs := [] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "2025-01-07", refs := [] },
    { ctx := "corpo", label := "16", status := .inForce, vigor := "2025-01-07", refs := [{ act := "Portaria 73/2018", art := "7", sub := "n1", ctx := "corpo" }] },
    { ctx := "corpo", label := "17", status := .revoked, vigor := "2020-12-30", refs := [] },
    { ctx := "corpo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 230/2018: Portaria n.º 230/2018  - Diário da República n.º 158/2018, Série I de 2018-08-17 -/
def a5136 : Act := { key := "Portaria 230/2018", title := "Portaria n.º 230/2018  - Diário da República n.º 158/2018, Série I de 2018-08-17", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "30", sub := "", ctx := "" }, { act := "DL 37/2018", art := "3", sub := "", ctx := "" }, { act := "DL 37/2018", art := "62", sub := "n5", ctx := "" }] },
    { ctx := "corpo", label := "2-A", status := .inForce, vigor := "2021-02-23", refs := [{ act := "DL 135/1999", art := "24", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "26", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "16", sub := "n2", ctx := "" }, { act := "DL 37/2018", art := "16", sub := "n3", ctx := "" }, { act := "DL 37/2018", art := "77", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "2021-02-23", refs := [{ act := "DL 37/2018", art := "25", sub := "", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "b", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "c", ctx := "" }, { act := "DL 37/2018", art := "5", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "59", sub := "n4", ctx := "" }, { act := "DL 37/2018", art := "59", sub := "n9", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "d", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "e", ctx := "" }, { act := "DL 37/2018", art := "62", sub := "n5", ctx := "" }, { act := "Portaria 230/2018", art := "62", sub := "n5", ctx := "corpo" }] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 37/2018", art := "26", sub := "b", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "c", ctx := "" }, { act := "DL 37/2018", art := "25", sub := "", ctx := "" }, { act := "DL 37/2018", art := "29", sub := "a", ctx := "" }, { act := "Portaria 230/2018", art := "4", sub := "n2", ctx := "corpo" }] },
    { ctx := "corpo", label := "5-A", status := .inForce, vigor := "2021-02-23", refs := [{ act := "Portaria 230/2018", art := "2", sub := "n2/a", ctx := "corpo" }, { act := "DL 37/2018", art := "7", sub := "n3", ctx := "" }, { act := "DL 37/2018", art := "13", sub := "n5", ctx := "" }, { act := "DL 37/2018", art := "65", sub := "n1", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "b", ctx := "" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "2023-08-24", refs := [{ act := "Portaria 230/2018", art := "4", sub := "n1", ctx := "corpo" }, { act := "Portaria 230/2018", art := "4", sub := "n3", ctx := "corpo" }, { act := "DL 37/2018", art := "7", sub := "n1/a", ctx := "" }, { act := "DL 37/2018", art := "4", sub := "e", ctx := "" }, { act := "DL 37/2018", art := "9", sub := "", ctx := "" }, { act := "DL 37/2018", art := "34", sub := "", ctx := "" }, { act := "DL 135/1999", art := "28-A", sub := "", ctx := "" }, { act := "DL 135/1999", art := "24", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "2021-02-23", refs := [{ act := "DL 37/2018", art := "26", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "b", ctx := "" }] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "2021-02-23", refs := [{ act := "DL 37/2018", art := "26", sub := "c", ctx := "" }] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "11", sub := "", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "d", ctx := "" }, { act := "DL 37/2018", art := "14", sub := "", ctx := "" }, { act := "DL 37/2018", art := "11", sub := "n3/a", ctx := "" }, { act := "DL 37/2018", art := "45", sub := "n3", ctx := "" }, { act := "DL 37/2018", art := "61", sub := "n2", ctx := "" }] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "12", sub := "", ctx := "" }, { act := "DL 37/2018", art := "12", sub := "n8/a", ctx := "" }, { act := "DL 37/2018", art := "12", sub := "n6", ctx := "" }, { act := "DL 37/2018", art := "17", sub := "", ctx := "" }, { act := "DL 37/2018", art := "38", sub := "n4", ctx := "" }, { act := "DL 37/2018", art := "72", sub := "", ctx := "" }, { act := "DL 37/2018", art := "12", sub := "n5", ctx := "" }] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "25", sub := "", ctx := "" }, { act := "DL 135/1999", art := "17", sub := "n3", ctx := "" }, { act := "DL 37/2018", art := "14", sub := "", ctx := "" }, { act := "DL 37/2018", art := "32", sub := "n2", ctx := "" }, { act := "DL 37/2018", art := "61", sub := "", ctx := "" }, { act := "DL 37/2018", art := "33", sub := "", ctx := "" }, { act := "DL 37/2018", art := "34", sub := "n3", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "b", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "c", ctx := "" }, { act := "DL 37/2018", art := "59", sub := "n4", ctx := "" }, { act := "DL 37/2018", art := "59", sub := "n9", ctx := "" }, { act := "DL 37/2018", art := "63", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "2021-02-23", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "58", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "58", sub := "b", ctx := "" }, { act := "DL 37/2018", art := "64", sub := "", ctx := "" }, { act := "DL 37/2018", art := "22", sub := "n6", ctx := "" }, { act := "Portaria 230/2018", art := "4", sub := "n2", ctx := "corpo" }, { act := "DL 37/2018", art := "63", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "65", sub := "n1", ctx := "" }, { act := "DL 37/2018", art := "65", sub := "n2", ctx := "" }, { act := "DL 37/2018", art := "41", sub := "n3", ctx := "" }, { act := "DL 37/2018", art := "72", sub := "", ctx := "" }, { act := "DL 37/2018", art := "73", sub := "", ctx := "" }, { act := "DL 37/2018", art := "76", sub := "", ctx := "" }, { act := "DL 37/2018", art := "70", sub := "n2", ctx := "" }, { act := "DL 135/1999", art := "22", sub := "n2", ctx := "" }, { act := "DL 135/1999", art := "22", sub := "n6", ctx := "" }] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "2023-08-24", refs := [{ act := "DL 37/2018", art := "8", sub := "", ctx := "" }, { act := "Portaria 230/2018", art := "7", sub := "n2", ctx := "corpo" }] },
    { ctx := "corpo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 37/2018", art := "5", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "5", sub := "d", ctx := "" }, { act := "DL 37/2018", art := "10", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 135/1999", art := "49", sub := "", ctx := "" }, { act := "Lei 81/2014", art := "30", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 37/2018", art := "26", sub := "a", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "b", ctx := "" }, { act := "DL 37/2018", art := "26", sub := "c", ctx := "" }] },
    { ctx := "corpo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 167/2018: Portaria n.º 167/2018  - Diário da República n.º 112/2018, Série I de 2018-06-12 -/
def a5137 : Act := { key := "Portaria 167/2018", title := "Portaria n.º 167/2018  - Diário da República n.º 112/2018, Série I de 2018-06-12", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2021-02-24", refs := [] },
    { ctx := "corpo", label := "2-A", status := .inForce, vigor := "2021-02-24", refs := [{ act := "DL 29/2018", art := "18", sub := "n5", ctx := "" }, { act := "DL 135/1999", art := "24", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2021-02-24", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "2021-02-24", refs := [{ act := "DL 29/2018", art := "8", sub := "", ctx := "" }, { act := "DL 29/2018", art := "9", sub := "", ctx := "" }, { act := "DL 29/2018", art := "15", sub := "n2", ctx := "" }, { act := "DL 29/2018", art := "16", sub := "n6", ctx := "" }, { act := "DL 29/2018", art := "16", sub := "n7", ctx := "" }, { act := "DL 135/1999", art := "17", sub := "n3", ctx := "" }, { act := "DL 29/2018", art := "5", sub := "n1/c", ctx := "" }, { act := "DL 29/2018", art := "3", sub := "n2", ctx := "" }, { act := "DL 29/2018", art := "16", sub := "n4", ctx := "" }, { act := "DL 29/2018", art := "16", sub := "n5", ctx := "" }, { act := "DL 29/2018", art := "16", sub := "n10", ctx := "" }, { act := "DL 135/1999", art := "28-A", sub := "", ctx := "" }, { act := "Portaria 167/2018", art := "16", sub := "n4", ctx := "corpo" }, { act := "Portaria 167/2018", art := "16", sub := "n5", ctx := "corpo" }, { act := "DL 29/2018", art := "15-A", sub := "", ctx := "" }, { act := "Portaria 167/2018", art := "15-A", sub := "", ctx := "corpo" }, { act := "DL 29/2018", art := "16", sub := "n3", ctx := "" }, { act := "DL 29/2018", art := "19", sub := "n3/b/ii", ctx := "" }, { act := "DL 135/1999", art := "22", sub := "n2", ctx := "" }, { act := "DL 135/1999", art := "22", sub := "n6", ctx := "" }] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "2023-12-08", refs := [{ act := "DL 29/2018", art := "19", sub := "n4", ctx := "" }, { act := "DL 29/2018", art := "20-A", sub := "", ctx := "" }, { act := "DL 89/2021", art := "4", sub := "n7", ctx := "" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 135/1999", art := "49", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 126/2018: Portaria n.º 126/2018  - Diário da República n.º 88/2018, Série I de 2018-05-08 -/
def a5138 : Act := { key := "Portaria 126/2018", title := "Portaria n.º 126/2018  - Diário da República n.º 88/2018, Série I de 2018-05-08", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "2023-04-01", refs := [] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 126/2018", art := "10", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 126/2018", art := "6", sub := "n1/l", ctx := "corpo" }] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 126/2018", art := "4", sub := "", ctx := "corpo" }, { act := "Portaria 126/2018", art := "15", sub := "", ctx := "corpo" }, { act := "Portaria 126/2018", art := "16", sub := "n2", ctx := "corpo" }, { act := "Portaria 126/2018", art := "21", sub := "n2", ctx := "corpo" }, { act := "Portaria 126/2018", art := "21", sub := "n3", ctx := "corpo" }, { act := "Portaria 126/2018", art := "22", sub := "", ctx := "corpo" }, { act := "Portaria 126/2018", art := "23", sub := "n1", ctx := "corpo" }] },
    { ctx := "corpo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 126/2018", art := "22", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 226-A/2018: Portaria n.º 226-A/2018  - Diário da República n.º 151/2018, 1º Suplemento, Série I de 2018-08-07 -/
def a5139 : Act := { key := "Portaria 226-A/2018", title := "Portaria n.º 226-A/2018  - Diário da República n.º 151/2018, 1º Suplemento, Série I de 2018-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "7", sub := "n4/a", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 51/2012", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "19", sub := "", ctx := "" }, { act := "DL 55/2018", art := "12", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "14", sub := "", ctx := "" }, { act := "DL 55/2018", art := "19", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "15", sub := "", ctx := "" }, { act := "Portaria 226-A/2018", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2025-03-07", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2023-09-09", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2023-09-09", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2018", art := "21", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 226-A/2018", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 226-A/2018", art := "20", sub := "", ctx := "decreto" }, { act := "Portaria 226-A/2018", art := "27", sub := "", ctx := "decreto" }, { act := "Portaria 226-A/2018", art := "28", sub := "", ctx := "decreto" }, { act := "Portaria 226-A/2018", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 226-A/2018", art := "20", sub := "n1", ctx := "decreto" }, { act := "Portaria 226-A/2018", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2023-09-09", refs := [{ act := "Lei 51/2012", art := "21", sub := "n4/b", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 226-A/2018", art := "26", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2023-09-09", refs := [{ act := "DL 55/2018", art := "25", sub := "n4", ctx := "" }, { act := "Portaria 226-A/2018", art := "26", sub := "n4", ctx := "decreto" }, { act := "Portaria 226-A/2018", art := "26", sub := "n4/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2023-09-09", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2023-09-09", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 226-A/2018", art := "15", sub := "n6/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 293/2018: Portaria n.º 293/2018  - Diário da República n.º 210/2018, Série I de 2018-10-31 -/
def a5140 : Act := { key := "Portaria 293/2018", title := "Portaria n.º 293/2018  - Diário da República n.º 210/2018, Série I de 2018-10-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-12-20", refs := [{ act := "Lei 45/2018", art := "10", sub := "n3", ctx := "" }, { act := "Lei 45/2018", art := "10", sub := "n2/b", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-12-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-12-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-12-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-12-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 293/2018", art := "2", sub := "n4", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n5", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n6", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n7", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n8", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n9", ctx := "decreto" }, { act := "Portaria 293/2018", art := "5", sub := "", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n2", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n3", ctx := "decreto" }, { act := "Portaria 293/2018", art := "2", sub := "n10", ctx := "decreto" }, { act := "Portaria 293/2018", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 293/2018", art := "3", sub := "n4", ctx := "decreto" }, { act := "Portaria 293/2018", art := "4", sub := "n1", ctx := "decreto" }, { act := "Portaria 293/2018", art := "4", sub := "n3", ctx := "decreto" }, { act := "Portaria 293/2018", art := "8", sub := "n2", ctx := "decreto" }, { act := "Portaria 293/2018", art := "3", sub := "n5", ctx := "decreto" }, { act := "Portaria 293/2018", art := "3", sub := "n6", ctx := "decreto" }, { act := "Portaria 293/2018", art := "4", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 9/2009", art := "51", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 15-A/2018: Portaria n.º 15-A/2018  - Diário da República n.º 9/2018, 1º Suplemento, Série I de 2018-01-12 -/
def a5141 : Act := { key := "Portaria 15-A/2018", title := "Portaria n.º 15-A/2018  - Diário da República n.º 9/2018, 1º Suplemento, Série I de 2018-01-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2025-04-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 15-A/2018", art := "2", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 242/2018: Portaria n.º 242/2018  - Diário da República n.º 169/2018, Série I de 2018-09-03 -/
def a5142 : Act := { key := "Portaria 242/2018", title := "Portaria n.º 242/2018  - Diário da República n.º 169/2018, Série I de 2018-09-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2026-02-26", refs := [{ act := "DL 58/2015", art := "5", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2026-02-26", refs := [{ act := "Portaria 242/2018", art := "5", sub := "", ctx := "anexo" }, { act := "Portaria 242/2018", art := "4", sub := "", ctx := "anexo" }, { act := "Lei 35/2014", art := "46", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2026-02-26", refs := [{ act := "Lei 35/2014", art := "46", sub := "", ctx := "" }, { act := "Portaria 242/2018", art := "6", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 7/2019: Portaria n.º 7/2019  - Diário da República n.º 5/2019, Série I de 2019-01-08 -/
def a5143 : Act := { key := "Portaria 7/2019", title := "Portaria n.º 7/2019  - Diário da República n.º 5/2019, Série I de 2019-01-08", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2021-07-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2021-07-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2021-07-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2021-07-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2021-07-17", refs := [] }
] }

/-- Portaria 17/2019: Portaria n.º 17/2019  - Diário da República n.º 10/2019, Série I de 2019-01-15 -/
def a5144 : Act := { key := "Portaria 17/2019", title := "Portaria n.º 17/2019  - Diário da República n.º 10/2019, Série I de 2019-01-15", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2020-01-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2020-01-25", refs := [] },
    { ctx := "decreto", label := "2-A", status := .revoked, vigor := "2020-01-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2020-01-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2020-01-25", refs := [] }
] }

/-- Portaria 50/2019: Portaria n.º 50/2019  - Diário da República n.º 28/2019, Série I de 2019-02-08 -/
def a5145 : Act := { key := "Portaria 50/2019", title := "Portaria n.º 50/2019  - Diário da República n.º 28/2019, Série I de 2019-02-08", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 16/2019: Portaria n.º 16/2019  - Diário da República n.º 10/2019, Série I de 2019-01-15 -/
def a5146 : Act := { key := "Portaria 16/2019", title := "Portaria n.º 16/2019  - Diário da República n.º 10/2019, Série I de 2019-01-15", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2019-01-16", refs := [{ act := "DL 246/2007", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 16/2019", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 65/2019: Portaria n.º 65/2019  - Diário da República n.º 35/2019, Série I de 2019-02-19 -/
def a5147 : Act := { key := "Portaria 65/2019", title := "Portaria n.º 65/2019  - Diário da República n.º 35/2019, Série I de 2019-02-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2026-08-01", refs := [{ act := "Lei 56/2023", art := "5", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-02-24", refs := [{ act := "Portaria 65/2019", art := "1", sub := "a", ctx := "decreto" }, { act := "Portaria 65/2019", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-02-24", refs := [{ act := "Portaria 65/2019", art := "1", sub := "a", ctx := "decreto" }, { act := "Portaria 65/2019", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-02-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-02-24", refs := [{ act := "Portaria 65/2019", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-02-24", refs := [{ act := "Portaria 65/2019", art := "1", sub := "a", ctx := "decreto" }, { act := "Portaria 65/2019", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 65/2019", art := "1", sub := "a", ctx := "decreto" }, { act := "Portaria 65/2019", art := "1", sub := "c", ctx := "decreto" }, { act := "Portaria 65/2019", art := "9", sub := "", ctx := "decreto" }, { act := "DL 287/2003", art := "13", sub := "f", ctx := "" }, { act := "DL 287/2003", art := "13", sub := "g", ctx := "" }, { act := "DL 287/2003", art := "13", sub := "h", ctx := "" }, { act := "DL 287/2003", art := "42", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8-A", status := .inForce, vigor := "2025-07-12", refs := [{ act := "DL 18/2008", art := "70", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 65/2019", art := "1", sub := "a", ctx := "decreto" }, { act := "Portaria 65/2019", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "12-A", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 56/2023", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "15-A", status := .inForce, vigor := "2026-08-01", refs := [{ act := "Lei 3/2019", art := "3", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "16-A", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 65/2019", art := "15-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 65/2019", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 38/2019: Portaria n.º 38/2019  - Diário da República n.º 20/2019, Série I de 2019-01-29 -/
def a5148 : Act := { key := "Portaria 38/2019", title := "Portaria n.º 38/2019  - Diário da República n.º 20/2019, Série I de 2019-01-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 38/2019", art := "8", sub := "n4/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 38/2019", art := "3", sub := "", ctx := "decreto" }, { act := "Portaria 38/2019", art := "7", sub := "n1/i", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2019-03-13", refs := [{ act := "Portaria 38/2019", art := "4", sub := "", ctx := "decreto" }, { act := "DL 197/1999", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 38/2019", art := "10", sub := "", ctx := "decreto" }, { act := "Portaria 38/2019", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 38/2019", art := "7", sub := "n1/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 195/2012", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 53/2019: Portaria n.º 53/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11 -/
def a5149 : Act := { key := "Portaria 53/2019", title := "Portaria n.º 53/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-01-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 96/2013", art := "3-A", sub := "n5/e", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 124/2006", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 53/2019", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 53/2019", art := "16", sub := "", ctx := "anexo" }, { act := "Portaria 53/2019", art := "23", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 52/2019: Portaria n.º 52/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11 -/
def a5150 : Act := { key := "Portaria 52/2019", title := "Portaria n.º 52/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-01-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 96/2013", art := "3-A", sub := "n5/e", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 124/2006", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 52/2019", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 52/2019", art := "16", sub := "", ctx := "anexo" }, { act := "Portaria 52/2019", art := "40", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 58/2019: Portaria n.º 58/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11 -/
def a5151 : Act := { key := "Portaria 58/2019", title := "Portaria n.º 58/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-01-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 96/2013", art := "3-A", sub := "n5/e", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 124/2006", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 58/2019", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 58/2019", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 58/2019", art := "43", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 57/2019: Portaria n.º 57/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11 -/
def a5152 : Act := { key := "Portaria 57/2019", title := "Portaria n.º 57/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-01-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 96/2013", art := "3-A", sub := "n5/e", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 124/2006", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 57/2019", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 57/2019", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 57/2019", art := "35", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 56/2019: Portaria n.º 56/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11 -/
def a5153 : Act := { key := "Portaria 56/2019", title := "Portaria n.º 56/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-01-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 96/2013", art := "3-A", sub := "n5/e", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 124/2006", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 56/2019", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2019-02-12", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 56/2019", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 56/2019", art := "36", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 55/2019: Portaria n.º 55/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11 -/
def a5154 : Act := { key := "Portaria 55/2019", title := "Portaria n.º 55/2019  - Diário da República n.º 29/2019, Série I de 2019-02-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-01-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 96/2013", art := "3-A", sub := "n5/e", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 124/2006", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 55/2019", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 55/2019", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 55/2019", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 114/2019: Portaria n.º 114/2019  - Diário da República n.º 74/2019, Série I de 2019-04-15 -/
def a5155 : Act := { key := "Portaria 114/2019", title := "Portaria n.º 114/2019  - Diário da República n.º 74/2019, Série I de 2019-04-15", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "5", sub := "n3", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "4", sub := "n5", ctx := "" }, { act := "DL 166/2014", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "7", sub := "", ctx := "" }, { act := "DL 166/2014", art := "4", sub := "", ctx := "" }, { act := "DL 166/2014", art := "6", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "5", sub := "n6", ctx := "" }, { act := "DL 166/2014", art := "7", sub := "n3", ctx := "" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "4", sub := "", ctx := "" }, { act := "Portaria 114/2019", art := "5", sub := "n1/a", ctx := "corpo" }, { act := "Portaria 114/2019", art := "5", sub := "n1/d", ctx := "corpo" }, { act := "DL 166/2014", art := "8", sub := "n6", ctx := "" }] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "8", sub := "n4", ctx := "" }] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "5", sub := "n6", ctx := "" }, { act := "DL 166/2014", art := "5", sub := "n3", ctx := "" }] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "9", sub := "n1", ctx := "" }] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "15", sub := "n2/a", ctx := "" }] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 114/2019", art := "17", sub := "n1/b/v", ctx := "corpo" }, { act := "Portaria 114/2019", art := "17", sub := "n1/b/vi", ctx := "corpo" }, { act := "Portaria 114/2019", art := "15", sub := "n1", ctx := "corpo" }] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "5", sub := "n6", ctx := "" }] },
    { ctx := "corpo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 166/2014", art := "19", sub := "", ctx := "" }, { act := "DL 166/2014", art := "6", sub := "n2", ctx := "" }, { act := "DL 166/2014", art := "9", sub := "n1", ctx := "" }, { act := "Portaria 114/2019", art := "15", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 113/2019: Portaria n.º 113/2019  - Diário da República n.º 74/2019, Série I de 2019-04-15 -/
def a5156 : Act := { key := "Portaria 113/2019", title := "Portaria n.º 113/2019  - Diário da República n.º 74/2019, Série I de 2019-04-15", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 55/2012", art := "12-A", sub := "n3", ctx := "" }, { act := "Lei 28/2014", art := "4", sub := "n3", ctx := "" }, { act := "DL 103/2006", art := "2", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2019-04-16", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 14/2019: Portaria n.º 14/2019  - Diário da República n.º 10/2019, Série I de 2019-01-15 -/
def a5157 : Act := { key := "Portaria 14/2019", title := "Portaria n.º 14/2019  - Diário da República n.º 10/2019, Série I de 2019-01-15", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 246/2007", art := "4", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5-A", status := .inForce, vigor := "2019-05-07", refs := [{ act := "DL 246/2007", art := "9", sub := "n2", ctx := "" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 167/2019: Portaria n.º 167/2019  - Diário da República n.º 103/2019, Série I de 2019-05-29 -/
def a5158 : Act := { key := "Portaria 167/2019", title := "Portaria n.º 167/2019  - Diário da República n.º 103/2019, Série I de 2019-05-29", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2019-05-30", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 168/2019: Portaria n.º 168/2019  - Diário da República n.º 104/2019, Série I de 2019-05-30 -/
def a5159 : Act := { key := "Portaria 168/2019", title := "Portaria n.º 168/2019  - Diário da República n.º 104/2019, Série I de 2019-05-30", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2026-01-24", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2026-01-24", refs := [] }
] }

/-- Portaria 148/2019: Portaria n.º 148/2019  - Diário da República n.º 94/2019, Série I de 2019-05-16 -/
def a5160 : Act := { key := "Portaria 148/2019", title := "Portaria n.º 148/2019  - Diário da República n.º 94/2019, Série I de 2019-05-16", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "2019-05-21", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2019-05-21", refs := [] }
] }

/-- Portaria 141/2019: Portaria n.º 141/2019  - Diário da República n.º 92/2019, Série I de 2019-05-14 -/
def a5161 : Act := { key := "Portaria 141/2019", title := "Portaria n.º 141/2019  - Diário da República n.º 92/2019, Série I de 2019-05-14", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 135/2009", art := "4", sub := "n6", ctx := "" }, { act := "DL 159/2012", art := "11", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 135/2009", art := "5", sub := "n9", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 200/2019: Portaria n.º 200/2019  - Diário da República n.º 122/2019, Série I de 2019-06-28 -/
def a5162 : Act := { key := "Portaria 200/2019", title := "Portaria n.º 200/2019  - Diário da República n.º 122/2019, Série I de 2019-06-28", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 233/2018", art := "13", sub := "", ctx := "" }, { act := "Portaria 233/2018", art := "17", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "2019-06-29", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 201-A/2019: Portaria n.º 201-A/2019  - Diário da República n.º 123/2019, 1º Suplemento, Série I de 2019-07-01 -/
def a5163 : Act := { key := "Portaria 201-A/2019", title := "Portaria n.º 201-A/2019  - Diário da República n.º 123/2019, 1º Suplemento, Série I de 2019-07-01", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 110/2018", art := "6", sub := "n2", ctx := "" }, { act := "DL 110/2018", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 201-A/2019", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 182/2019: Portaria n.º 182/2019  - Diário da República n.º 111/2019, Série I de 2019-06-11 -/
def a5164 : Act := { key := "Portaria 182/2019", title := "Portaria n.º 182/2019  - Diário da República n.º 111/2019, Série I de 2019-06-11", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2019-07-18", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 241-A/2019: Portaria n.º 241-A/2019  - Diário da República n.º 145/2019, 1º Suplemento, Série I de 2019-07-31 -/
def a5165 : Act := { key := "Portaria 241-A/2019", title := "Portaria n.º 241-A/2019  - Diário da República n.º 145/2019, 1º Suplemento, Série I de 2019-07-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 231/2019: Portaria n.º 231/2019  - Diário da República n.º 139/2019, Série I de 2019-07-23 -/
def a5166 : Act := { key := "Portaria 231/2019", title := "Portaria n.º 231/2019  - Diário da República n.º 139/2019, Série I de 2019-07-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 35/2014", art := "39-A", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-03-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 231/2019", art := "8", sub := "b", ctx := "decreto" }, { act := "Portaria 231/2019", art := "8", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2022-03-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2022-03-31", refs := [{ act := "Portaria 231/2019", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2023-04-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2022-03-31", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 284/2019: Portaria n.º 284/2019  - Diário da República n.º 167/2019, Série I de 2019-09-02 -/
def a5167 : Act := { key := "Portaria 284/2019", title := "Portaria n.º 284/2019  - Diário da República n.º 167/2019, Série I de 2019-09-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

end PtLaw.Acts