import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 230/1995: Portaria n.º 230/95 - Diário da República n.º 73/1995, Série I-B de 1995-03-27. -/
def a194986 : Act := { key := "Portaria 230/1995", title := "Portaria n.º 230/95 - Diário da República n.º 73/1995, Série I-B de 1995-03-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-03-27", refs := [] }
] }

/-- Portaria 232/1995: Portaria n.º 232/95 - Diário da República n.º 73/1995, Série I-B de 1995-03-27. -/
def a194995 : Act := { key := "Portaria 232/1995", title := "Portaria n.º 232/95 - Diário da República n.º 73/1995, Série I-B de 1995-03-27.", articles := [
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-27", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-03-27", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-03-27", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-03-27", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1995-03-27", refs := [] }
] }

/-- Lei 8/1995: Lei n.º 8/95 - Diário da República n.º 75/1995, Série I-A de 1995-03-29. -/
def a195013 : Act := { key := "Lei 8/1995", title := "Lei n.º 8/95 - Diário da República n.º 75/1995, Série I-A de 1995-03-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-29", refs := [{ act := "Lei 8/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1995-03-29", refs := [{ act := "Lei 65/1993", art := "20", sub := "n1/f", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1995-03-29", refs := [{ act := "Lei 8/1995", art := "3", sub := "n1", ctx := "anexo" }] }
] }

/-- Portaria 245/1995: Portaria n.º 245/95 - Diário da República n.º 75/1995, Série I-B de 1995-03-29. -/
def a195015 : Act := { key := "Portaria 245/1995", title := "Portaria n.º 245/95 - Diário da República n.º 75/1995, Série I-B de 1995-03-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1995-03-29", refs := [] }
] }

/-- Lei 7/1995: Lei n.º 7/95 - Diário da República n.º 75/1995, Série I-A de 1995-03-29. -/
def a195018 : Act := { key := "Lei 7/1995", title := "Lei n.º 7/95 - Diário da República n.º 75/1995, Série I-A de 1995-03-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 26/1994", art := "1", sub := "", ctx := "" }, { act := "DL 26/1994", art := "2", sub := "", ctx := "" }, { act := "DL 26/1994", art := "4", sub := "", ctx := "" }, { act := "DL 26/1994", art := "6", sub := "", ctx := "" }, { act := "DL 26/1994", art := "8", sub := "", ctx := "" }, { act := "DL 26/1994", art := "9", sub := "", ctx := "" }, { act := "DL 26/1994", art := "10", sub := "", ctx := "" }, { act := "DL 26/1994", art := "11", sub := "", ctx := "" }, { act := "DL 26/1994", art := "13", sub := "", ctx := "" }, { act := "DL 26/1994", art := "14", sub := "", ctx := "" }, { act := "DL 26/1994", art := "16", sub := "", ctx := "" }, { act := "DL 26/1994", art := "17", sub := "", ctx := "" }, { act := "DL 26/1994", art := "18", sub := "", ctx := "" }, { act := "DL 26/1994", art := "22", sub := "", ctx := "" }, { act := "DL 26/1994", art := "23", sub := "", ctx := "" }, { act := "DL 26/1994", art := "24", sub := "", ctx := "" }, { act := "DL 26/1994", art := "26", sub := "", ctx := "" }, { act := "DL 26/1994", art := "27", sub := "", ctx := "" }, { act := "DL 26/1994", art := "28", sub := "", ctx := "" }, { act := "DL 26/1994", art := "30", sub := "", ctx := "" }, { act := "DL 26/1994", art := "31", sub := "", ctx := "" }, { act := "DL 26/1994", art := "32", sub := "", ctx := "" }, { act := "Lei 7/1995", art := "1", sub := "", ctx := "decreto" }, { act := "DL 441/1991", art := "13", sub := "", ctx := "" }, { act := "DL 441/1991", art := "23", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-29", refs := [{ act := "Lei 7/1995", art := "8", sub := "n2/a", ctx := "decreto" }, { act := "Lei 7/1995", art := "8", sub := "n2/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-03-29", refs := [{ act := "Lei 7/1995", art := "4", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-29", refs := [{ act := "Lei 7/1995", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-03-29", refs := [{ act := "Lei 7/1995", art := "5", sub := "", ctx := "decreto" }, { act := "Lei 7/1995", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-03-29", refs := [] }
] }

/-- DLR 4/1995/A: Decreto Legislativo Regional n.º 4/95/A - Diário da República n.º 75/1995, Série I-A de 1995-03-29. -/
def a195019 : Act := { key := "DLR 4/1995/A", title := "Decreto Legislativo Regional n.º 4/95/A - Diário da República n.º 75/1995, Série I-A de 1995-03-29.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-29", refs := [] }
] }

/-- DL 55/1995: Decreto-Lei n.º 55/95 - Diário da República n.º 75/1995, Série I-A de 1995-03-29. -/
def a195022 : Act := { key := "DL 55/1995", title := "Decreto-Lei n.º 55/95 - Diário da República n.º 75/1995, Série I-A de 1995-03-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "36", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "7", sub := "n2", ctx := "decreto" }, { act := "DL 55/1995", art := "7", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "7", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "8", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "8", sub := "n1/d", ctx := "decreto" }, { act := "DL 55/1995", art := "8", sub := "n1/e", ctx := "decreto" }, { act := "DL 55/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "DL 55/1995", art := "8", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 433/1982", art := "21", sub := "n1/e", ctx := "" }, { act := "DL 396/1991", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 411/1991", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "26", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "28", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "32", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "96", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "97", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 4/2015", art := "72", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "35", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "36", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "51", sub := "n2", ctx := "decreto" }, { act := "DL 55/1995", art := "17", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "45", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "48", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "44", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "45", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "48", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "61", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "96", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "35", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "56", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "17", sub := "a", ctx := "decreto" }, { act := "DL 55/1995", art := "17", sub := "c", ctx := "decreto" }, { act := "DL 55/1995", art := "45", sub := "n1", ctx := "decreto" }, { act := "DL 55/1995", art := "46", sub := "n1/b", ctx := "decreto" }, { act := "DL 55/1995", art := "46", sub := "n1/c", ctx := "decreto" }, { act := "DL 55/1995", art := "47", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "39", sub := "n2", ctx := "decreto" }, { act := "DL 55/1995", art := "43", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "17", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "44", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "53", sub := "n1", ctx := "decreto" }, { act := "DL 55/1995", art := "53", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "55", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "55", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "53", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "59", sub := "n2", ctx := "decreto" }, { act := "DL 55/1995", art := "60", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "62", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "18", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 4/2015", art := "103", sub := "", ctx := "" }, { act := "DL 4/2015", art := "104", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "75", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "76", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "60", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "85", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "82", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "84", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "44", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "48", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "67", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "72", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "78", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "90", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "91", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "91", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "72", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "78", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "36", sub := "n1/b", ctx := "decreto" }, { act := "DL 55/1995", art := "99", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "26", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "28", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "52", sub := "n1", ctx := "decreto" }, { act := "DL 55/1995", art := "85", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "36", sub := "n1/a", ctx := "decreto" }, { act := "DL 55/1995", art := "42", sub := "n8", ctx := "decreto" }, { act := "DL 55/1995", art := "70", sub := "n2", ctx := "decreto" }, { act := "DL 55/1995", art := "70", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "17", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "18", sub := "", ctx := "decreto" }, { act := "DL 55/1995", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 100/1984", art := "53", sub := "n1/j", ctx := "" }, { act := "DL 55/1995", art := "7", sub := "n2/a", ctx := "" }, { act := "DL 55/1995", art := "12", sub := "", ctx := "decreto" }, { act := "DL 390/1982", art := "6", sub := "a", ctx := "" }, { act := "DL 390/1982", art := "6", sub := "b", ctx := "" }, { act := "DL 55/1995", art := "7", sub := "n2/b", ctx := "" }, { act := "DL 55/1995", art := "7", sub := "n5", ctx := "decreto" }, { act := "DL 55/1995", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1995-03-29", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1995-03-29", refs := [{ act := "DL 55/1995", art := "36", sub := "n1/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "1995-03-29", refs := [] }
] }

/-- RCM 27/1995: Resolução do Conselho de Ministros n.º 27/95 - Diário da República n.º 76/1995, Série I-B de 1995-03-30. -/
def a195028 : Act := { key := "RCM 27/1995", title := "Resolução do Conselho de Ministros n.º 27/95 - Diário da República n.º 76/1995, Série I-B de 1995-03-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-03-30", refs := [{ act := "DL 448/1991", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-03-30", refs := [{ act := "DL 93/1990", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-03-30", refs := [{ act := "RCM 27/1995", art := "59", sub := "n2", ctx := "decreto" }, { act := "DL 93/1990", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-03-30", refs := [{ act := "RCM 27/1995", art := "59", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-03-30", refs := [] }
] }

/-- DRR 9/1995/A: Decreto Regulamentar Regional n.º 9/95/A - Diário da República n.º 76/1995, Série I-B de 1995-03-30. -/
def a195037 : Act := { key := "DRR 9/1995/A", title := "Decreto Regulamentar Regional n.º 9/95/A - Diário da República n.º 76/1995, Série I-B de 1995-03-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-03-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-03-30", refs := [] }
] }

/-- RAR 17/1995: Resolução da Assembleia da República n.º 17/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31. -/
def a195050 : Act := { key := "RAR 17/1995", title := "Resolução da Assembleia da República n.º 17/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-31", refs := [{ act := "RAR 17/1995", art := "4", sub := "n2", ctx := "decreto" }, { act := "RAR 17/1995", art := "2", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-03-31", refs := [{ act := "RAR 17/1995", art := "2", sub := "c", ctx := "decreto" }, { act := "RAR 17/1995", art := "2", sub := "d", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-03-31", refs := [{ act := "RAR 17/1995", art := "2", sub := "d", ctx := "decreto" }, { act := "RAR 17/1995", art := "2", sub := "c", ctx := "decreto" }, { act := "RAR 17/1995", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-31", refs := [{ act := "RAR 17/1995", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 17/1995", art := "8", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-03-31", refs := [{ act := "RAR 17/1995", art := "2", sub := "a", ctx := "decreto" }, { act := "RAR 17/1995", art := "2", sub := "b", ctx := "decreto" }, { act := "RAR 17/1995", art := "2", sub := "d", ctx := "decreto" }, { act := "RAR 17/1995", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 17/1995", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-03-31", refs := [] }
] }

/-- DL 56/1995: Decreto-Lei n.º 56/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31. -/
def a195051 : Act := { key := "DL 56/1995", title := "Decreto-Lei n.º 56/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 56/1995", art := "9", sub := "", ctx := "decreto" }, { act := "DL 56/1995", art := "8", sub := "n2", ctx := "decreto" }, { act := "DL 56/1995", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 39/1993", art := "1", sub := "", ctx := "" }, { act := "Lei 11/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 56/1995", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 56/1995", art := "3", sub := "", ctx := "decreto" }, { act := "DL 56/1995", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 56/1995", art := "4", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-03-31", refs := [{ act := "Lei 11/1990", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 142-A/1991", art := "525", sub := "n2", ctx := "" }, { act := "DL 142-A/1991", art := "525", sub := "n3", ctx := "" }, { act := "DL 142-A/1991", art := "530", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-03-31", refs := [] }
] }

/-- DL 57/1995: Decreto-Lei n.º 57/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31. -/
def a195052 : Act := { key := "DL 57/1995", title := "Decreto-Lei n.º 57/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-31", refs := [{ act := "Lei 11/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 57/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 57/1995", art := "2", sub := "n1", ctx := "decreto" }, { act := "DL 57/1995", art := "8", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 57/1995", art := "2", sub := "n1", ctx := "decreto" }, { act := "DL 57/1995", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 57/1995", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 57/1995", art := "1", sub := "n1", ctx := "decreto" }, { act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 57/1995", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-03-31", refs := [] }
] }

/-- DL 58/1995: Decreto-Lei n.º 58/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31. -/
def a195056 : Act := { key := "DL 58/1995", title := "Decreto-Lei n.º 58/95 - Diário da República n.º 77/1995, Série I-A de 1995-03-31.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "53", sub := "n1/b", ctx := "decreto" }, { act := "DL 58/1995", art := "53", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 427/1989", art := "23", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "71", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "71", sub := "n3", ctx := "decreto" }, { act := "DL 58/1995", art := "71", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "67", sub := "", ctx := "" }, { act := "DL 58/1995", art := "69", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 15/1993", art := "39", sub := "n1/c", ctx := "" }] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "89", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "58", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 204/1983", art := "76", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 296/1991", art := "3", sub := "n5/a", ctx := "" }, { act := "DL 296/1991", art := "3", sub := "n5/b", ctx := "" }, { act := "DL 296/1991", art := "3", sub := "n5/c", ctx := "" }, { act := "DL 353-A/1989", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 353-A/1989", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "107", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "113", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 5/1991", art := "15", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "114", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "72", sub := "n2", ctx := "decreto" }, { act := "DL 58/1995", art := "70", sub := "", ctx := "decreto" }, { act := "DL 314/1978", art := "18", sub := "i", ctx := "" }, { act := "DL 314/1978", art := "18", sub := "l", ctx := "" }, { act := "DL 58/1995", art := "6", sub := "a", ctx := "" }, { act := "DL 58/1995", art := "8", sub := "n1/a", ctx := "" }, { act := "DL 58/1995", art := "71", sub := "n3", ctx := "" }, { act := "DL 314/1978", art := "121", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "120", status := .inForce, vigor := "1995-03-31", refs := [] },
    { ctx := "decreto", label := "121", status := .inForce, vigor := "1995-03-31", refs := [{ act := "DL 58/1995", art := "98", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 266/1995: Portaria n.º 266/95 - Diário da República n.º 78/1995, Série I-B de 1995-04-01. -/
def a195062 : Act := { key := "Portaria 266/1995", title := "Portaria n.º 266/95 - Diário da República n.º 78/1995, Série I-B de 1995-04-01.", articles := [
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1995-04-01", refs := [] }
] }

/-- RCM 28/1995: Resolução do Conselho de Ministros n.º 28/95 - Diário da República n.º 79/1995, Série I-B de 1995-04-03. -/
def a195063 : Act := { key := "RCM 28/1995", title := "Resolução do Conselho de Ministros n.º 28/95 - Diário da República n.º 79/1995, Série I-B de 1995-04-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-03", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-03", refs := [{ act := "DL 328/1986", art := "12", sub := "", ctx := "" }, { act := "DL 468/1971", art := "3", sub := "", ctx := "" }, { act := "DL 468/1971", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-03", refs := [{ act := "RCM 28/1995", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-03", refs := [{ act := "DL 448/1991", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-03", refs := [{ act := "DL 448/1991", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-03", refs := [{ act := "DL 69/1990", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-04-03", refs := [{ act := "RCM 28/1995", art := "32", sub := "", ctx := "decreto" }, { act := "RCM 28/1995", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-03", refs := [{ act := "RCM 28/1995", art := "39", sub := "a", ctx := "decreto" }, { act := "RCM 28/1995", art := "39", sub := "b", ctx := "decreto" }, { act := "RCM 28/1995", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-03", refs := [{ act := "RCM 28/1995", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-04-03", refs := [{ act := "DL 69/1990", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-04-03", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-03", refs := [] }
] }

/-- DRR 5/1995/M: Decreto Regulamentar Regional n.º 5/95/M - Diário da República n.º 80/1995, Série I-B de 1995-04-04. -/
def a195065 : Act := { key := "DRR 5/1995/M", title := "Decreto Regulamentar Regional n.º 5/95/M - Diário da República n.º 80/1995, Série I-B de 1995-04-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-04", refs := [] }
] }

/-- RCM 29/1995: Resolução do Conselho de Ministros n.º 29/95 - Diário da República n.º 80/1995, Série I-B de 1995-04-04. -/
def a195070 : Act := { key := "RCM 29/1995", title := "Resolução do Conselho de Ministros n.º 29/95 - Diário da República n.º 80/1995, Série I-B de 1995-04-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-04", refs := [{ act := "DL 69/1990", art := "24", sub := "", ctx := "" }, { act := "DL 69/1990", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-04", refs := [{ act := "RCM 29/1995", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-04", refs := [{ act := "RCM 29/1995", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-04-04", refs := [{ act := "RCM 29/1995", art := "23", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "27", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "45", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1995-04-04", refs := [{ act := "RCM 29/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "9", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "10", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "4", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "3", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "6", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "2", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "12", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "14", sub := "n3", ctx := "decreto" }, { act := "RCM 29/1995", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-04", refs := [{ act := "DL 468/1971", art := "15", sub := "", ctx := "" }, { act := "DL 468/1971", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "261", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "262", status := .inForce, vigor := "1995-04-04", refs := [{ act := "RCM 29/1995", art := "5", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "7", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "12", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "42", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "12", sub := "n4/b", ctx := "decreto" }, { act := "RCM 29/1995", art := "43", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "44", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "42", sub := "n1", ctx := "decreto" }, { act := "RCM 29/1995", art := "42", sub := "n2", ctx := "decreto" }, { act := "DL 90/1990", art := "12", sub := "", ctx := "" }, { act := "DL 90/1990", art := "12", sub := "n4", ctx := "" }, { act := "RCM 29/1995", art := "1", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "1", sub := "n1", ctx := "decreto" }, { act := "DL 175/1988", art := "5", sub := "n1", ctx := "" }, { act := "RCM 29/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 400/1984", art := "1", sub := "n1/b", ctx := "" }, { act := "DL 400/1984", art := "1", sub := "n2", ctx := "" }, { act := "DR 55/1981", art := "3", sub := "", ctx := "" }, { act := "DL 327/1980", art := "2", sub := "b", ctx := "" }, { act := "RCM 29/1995", art := "6", sub := "", ctx := "decreto" }, { act := "DL 794/1976", art := "12", sub := "", ctx := "" }, { act := "RCM 29/1995", art := "22", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "23", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "40", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "1", sub := "", ctx := "" }, { act := "RCM 29/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "9", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "10", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "8", sub := "a", ctx := "decreto" }, { act := "RCM 29/1995", art := "3", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "4", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "30", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "33", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "30", sub := "n2", ctx := "decreto" }, { act := "RCM 29/1995", art := "77", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "25", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "45", sub := "", ctx := "decreto" }, { act := "DL 488/1985", art := "7", sub := "n1", ctx := "" }, { act := "RCM 29/1995", art := "79", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "139", sub := "", ctx := "decreto" }, { act := "RCM 29/1995", art := "48", sub := "", ctx := "decreto" }, { act := "DL 597/1973", art := "6", sub := "n1/b", ctx := "" }, { act := "DL 597/1973", art := "11", sub := "", ctx := "" }, { act := "DL 597/1973", art := "24", sub := "", ctx := "" }, { act := "DL 45987/1964", art := "5", sub := "", ctx := "" }, { act := "DL 45987/1964", art := "4", sub := "", ctx := "" }] }
] }

/-- DRR 6/1995/M: Decreto Regulamentar Regional n.º 6/95/M - Diário da República n.º 80/1995, Série I-B de 1995-04-04. -/
def a195071 : Act := { key := "DRR 6/1995/M", title := "Decreto Regulamentar Regional n.º 6/95/M - Diário da República n.º 80/1995, Série I-B de 1995-04-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-04", refs := [] }
] }

/-- RCM 30/1995: Resolução do Conselho de Ministros n.º 30/95 - Diário da República n.º 81/1995, Série I-B de 1995-04-05. -/
def a195075 : Act := { key := "RCM 30/1995", title := "Resolução do Conselho de Ministros n.º 30/95 - Diário da República n.º 81/1995, Série I-B de 1995-04-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-05", refs := [{ act := "RCM 30/1995", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-05", refs := [{ act := "RCM 30/1995", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-05", refs := [{ act := "RCM 30/1995", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-05", refs := [{ act := "RCM 30/1995", art := "27", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-05", refs := [{ act := "RCM 30/1995", art := "27", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-05", refs := [{ act := "RCM 30/1995", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1995-04-05", refs := [] }
] }

/-- DRR 7/1995/M: Decreto Regulamentar Regional n.º 7/95/M - Diário da República n.º 81/1995, Série I-B de 1995-04-05. -/
def a195078 : Act := { key := "DRR 7/1995/M", title := "Decreto Regulamentar Regional n.º 7/95/M - Diário da República n.º 81/1995, Série I-B de 1995-04-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-05", refs := [{ act := "DRR 7/1995/M", art := "1", sub := "", ctx := "" }] }
] }

/-- DRR 8/1995/M: Decreto Regulamentar Regional n.º 8/95/M - Diário da República n.º 81/1995, Série I-B de 1995-04-05. -/
def a195079 : Act := { key := "DRR 8/1995/M", title := "Decreto Regulamentar Regional n.º 8/95/M - Diário da República n.º 81/1995, Série I-B de 1995-04-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-05", refs := [{ act := "DL 241/1994", art := "3", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-05", refs := [{ act := "DL 241/1994", art := "5", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-05", refs := [] }
] }

/-- DL 59/1995: Decreto-Lei n.º 59/95 - Diário da República n.º 81/1995, Série I-A de 1995-04-05. -/
def a195083 : Act := { key := "DL 59/1995", title := "Decreto-Lei n.º 59/95 - Diário da República n.º 81/1995, Série I-A de 1995-04-05.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1995-04-05", refs := [] }
] }

/-- RCM 31/1995: Resolução do Conselho de Ministros n.º 31/95 - Diário da República n.º 82/1995, Série I-B de 1995-04-06. -/
def a195085 : Act := { key := "RCM 31/1995", title := "Resolução do Conselho de Ministros n.º 31/95 - Diário da República n.º 82/1995, Série I-B de 1995-04-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-06", refs := [{ act := "RCM 31/1995", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-06", refs := [{ act := "RCM 31/1995", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-06", refs := [{ act := "RCM 31/1995", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-06", refs := [{ act := "RCM 31/1995", art := "15", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-06", refs := [{ act := "RCM 31/1995", art := "16", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "17", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-06", refs := [{ act := "RCM 31/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 31/1995", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-04-06", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-04-06", refs := [{ act := "RCM 31/1995", art := "15", sub := "n2", ctx := "decreto" }, { act := "RCM 31/1995", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-04-06", refs := [] }
] }

/-- Portaria 277/1995: Portaria n.º 277/95 - Diário da República n.º 83/1995, Série I-B de 1995-04-07. -/
def a195118 : Act := { key := "Portaria 277/1995", title := "Portaria n.º 277/95 - Diário da República n.º 83/1995, Série I-B de 1995-04-07.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1995-04-07", refs := [{ act := "DL 9/1994", art := "18", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Portaria 277/1995", art := "4", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Portaria 277/1995", art := "1", sub := "n1", ctx := "anexo" }, { act := "Portaria 277/1995", art := "1", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "2", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "3", sub := "", ctx := "anexo" }, { act := "DL 9/1994", art := "18", sub := "", ctx := "" }, { act := "Portaria 277/1995", art := "4", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "5", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "6", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "4", sub := "n2", ctx := "anexo" }, { act := "Portaria 277/1995", art := "7", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "8", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "6", sub := "n2", ctx := "anexo" }, { act := "Portaria 277/1995", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Portaria 277/1995", art := "1", sub := "n1", ctx := "anexo" }, { act := "Portaria 277/1995", art := "1", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "2", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "3", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "4", sub := "", ctx := "anexo" }, { act := "DL 9/1994", art := "18", sub := "", ctx := "" }, { act := "Portaria 277/1995", art := "5", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "6", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "7", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "8", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "6", sub := "n2", ctx := "anexo" }, { act := "Portaria 277/1995", art := "9", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "10", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "11", sub := "", ctx := "anexo" }, { act := "Portaria 277/1995", art := "12", sub := "", ctx := "anexo" }] }
] }

/-- Lei 9/1995: Lei n.º 9/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195119 : Act := { key := "Lei 9/1995", title := "Lei n.º 9/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "37", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-04-07", refs := [{ act := "DL 406/1974", art := "14", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "70", sub := "", ctx := "decreto" }, { act := "Lei 9/1995", art := "66-A", sub := "", ctx := "decreto" }, { act := "Lei 9/1995", art := "66-B", sub := "", ctx := "decreto" }, { act := "Lei 9/1995", art := "66-C", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "84", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "66-B", sub := "", ctx := "decreto" }, { act := "Lei 9/1995", art := "66-C", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "77", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "41-A", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "40", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66-A", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "40", sub := "", ctx := "decreto" }, { act := "Lei 9/1995", art := "41-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66-B", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "84", sub := "n1", ctx := "decreto" }, { act := "Lei 9/1995", art := "84", sub := "n2", ctx := "decreto" }, { act := "Lei 9/1995", art := "31", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66-C", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "66-A", sub := "n1/d", ctx := "decreto" }, { act := "Lei 9/1995", art := "66-A", sub := "n1/e", ctx := "decreto" }, { act := "Lei 9/1995", art := "66-A", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "73-A", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 9/1995", art := "66-B", sub := "", ctx := "decreto" }, { act := "Lei 9/1995", art := "3", sub := "", ctx := "decreto" }, { act := "Lei 9/1995", art := "66-B", sub := "n7", ctx := "decreto" }] }
] }

/-- Lei 10/1995: Lei n.º 10/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195120 : Act := { key := "Lei 10/1995", title := "Lei n.º 10/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 14/1979", art := "2", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "5", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "9", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "23", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "24", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "40", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "44", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "50", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "53", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "59", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "79", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "87", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "90", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "91", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "92", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "95", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "97", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "98", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "105", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "107", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "108", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "111-A", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "112", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "133", sub := "", ctx := "" }, { act := "Lei 14/1979", art := "134", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "22", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "47", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-04-07", refs := [{ act := "DL 406/1974", art := "14", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "97", sub := "", ctx := "decreto" }, { act := "Lei 10/1995", art := "79-A", sub := "", ctx := "decreto" }, { act := "Lei 10/1995", art := "79-B", sub := "", ctx := "decreto" }, { act := "Lei 10/1995", art := "79-C", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "79-B", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "31", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "96", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "79-B", sub := "", ctx := "decreto" }, { act := "Lei 10/1995", art := "79-C", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "111-A", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "90", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1995-04-07", refs := [{ act := "Lei 10/1995", art := "107", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "133", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "134", status := .inForce, vigor := "1995-04-07", refs := [] }
] }

/-- DL 64/1995: Decreto-Lei n.º 64/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195121 : Act := { key := "DL 64/1995", title := "Decreto-Lei n.º 64/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-07", refs := [] }
] }

/-- DL 65/1995: Decreto-Lei n.º 65/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195122 : Act := { key := "DL 65/1995", title := "Decreto-Lei n.º 65/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-07", refs := [{ act := "DL 65/1995", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-07", refs := [{ act := "DL 65/1995", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-07", refs := [] }
] }

/-- DL 60/1995: Decreto-Lei n.º 60/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195123 : Act := { key := "DL 60/1995", title := "Decreto-Lei n.º 60/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-07", refs := [] }
] }

/-- DL 62/1995: Decreto-Lei n.º 62/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195124 : Act := { key := "DL 62/1995", title := "Decreto-Lei n.º 62/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-07", refs := [] }
] }

/-- DL 63/1995: Decreto-Lei n.º 63/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195125 : Act := { key := "DL 63/1995", title := "Decreto-Lei n.º 63/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-07", refs := [{ act := "DL 310/1990", art := "8", sub := "", ctx := "" }] }
] }

/-- DL 61/1995: Decreto-Lei n.º 61/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07. -/
def a195126 : Act := { key := "DL 61/1995", title := "Decreto-Lei n.º 61/95 - Diário da República n.º 83/1995, Série I-A de 1995-04-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-07", refs := [{ act := "DL 351/1993", art := "2", sub := "n1", ctx := "" }, { act := "Lei 41/2013", art := "146", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-07", refs := [] }
] }

/-- DL 66/1995: Decreto-Lei n.º 66/95 - Diário da República n.º 84/1995, Série I-A de 1995-04-08. -/
def a195127 : Act := { key := "DL 66/1995", title := "Decreto-Lei n.º 66/95 - Diário da República n.º 84/1995, Série I-A de 1995-04-08.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1995-04-08", refs := [] }
] }

/-- DL 67/1995: Decreto-Lei n.º 67/95 - Diário da República n.º 84/1995, Série I-A de 1995-04-08. -/
def a195131 : Act := { key := "DL 67/1995", title := "Decreto-Lei n.º 67/95 - Diário da República n.º 84/1995, Série I-A de 1995-04-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-08", refs := [{ act := "DL 43/1994", art := "2", sub := "", ctx := "" }, { act := "DL 43/1994", art := "6", sub := "", ctx := "" }, { act := "DL 43/1994", art := "9", sub := "", ctx := "" }, { act := "DL 43/1994", art := "10", sub := "", ctx := "" }, { act := "DL 43/1994", art := "14", sub := "", ctx := "" }, { act := "DL 43/1994", art := "15", sub := "", ctx := "" }, { act := "DL 43/1994", art := "16", sub := "", ctx := "" }, { act := "DL 43/1994", art := "17", sub := "", ctx := "" }, { act := "DL 43/1994", art := "18", sub := "", ctx := "" }, { act := "DL 43/1994", art := "19", sub := "", ctx := "" }, { act := "DL 43/1994", art := "20", sub := "", ctx := "" }, { act := "DL 43/1994", art := "21", sub := "", ctx := "" }, { act := "DL 43/1994", art := "22", sub := "", ctx := "" }, { act := "DL 43/1994", art := "23", sub := "", ctx := "" }, { act := "DL 43/1994", art := "30", sub := "", ctx := "" }, { act := "DL 43/1994", art := "31", sub := "", ctx := "" }, { act := "DL 43/1994", art := "33", sub := "", ctx := "" }, { act := "DL 43/1994", art := "36", sub := "", ctx := "" }, { act := "DL 43/1994", art := "37", sub := "", ctx := "" }, { act := "DL 43/1994", art := "38", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-08", refs := [{ act := "DL 67/1995", art := "3", sub := "a", ctx := "decreto" }, { act := "DL 67/1995", art := "3", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-08", refs := [{ act := "DL 11/1993", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-08", refs := [{ act := "DL 67/1995", art := "6", sub := "b", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "d", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "e", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "i", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "l", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-08", refs := [{ act := "DL 67/1995", art := "6", sub := "b", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "d", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "f", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "h", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "j", ctx := "decreto" }, { act := "DL 67/1995", art := "6", sub := "m", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-08", refs := [{ act := "DL 67/1995", art := "19", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-08", refs := [] }
] }

/-- Portaria 284/1995: Portaria n.º 284/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10. -/
def a195133 : Act := { key := "Portaria 284/1995", title := "Portaria n.º 284/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10.", articles := [
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-10", refs := [] }
] }

/-- RCM 33/1995: Resolução do Conselho de Ministros n.º 33/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10. -/
def a195136 : Act := { key := "RCM 33/1995", title := "Resolução do Conselho de Ministros n.º 33/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-10", refs := [{ act := "DL 69/1990", art := "24", sub := "n1/c", ctx := "" }, { act := "DL 69/1990", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-10", refs := [{ act := "DL 69/1990", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-10", refs := [{ act := "DL 448/1991", art := "16", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-10", refs := [{ act := "RCM 33/1995", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-10", refs := [{ act := "RCM 33/1995", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-10", refs := [{ act := "RCM 33/1995", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-10", refs := [{ act := "RCM 33/1995", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-10", refs := [{ act := "RCM 33/1995", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-10", refs := [{ act := "RCM 33/1995", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-10", refs := [{ act := "DL 448/1991", art := "16", sub := "", ctx := "" }, { act := "RCM 33/1995", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-04-10", refs := [{ act := "RCM 33/1995", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-04-10", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-04-10", refs := [] }
] }

/-- Portaria 290/1995: Portaria n.º 290/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10. -/
def a195141 : Act := { key := "Portaria 290/1995", title := "Portaria n.º 290/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-10", refs := [] }
] }

/-- Portaria 293/1995: Portaria n.º 293/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10. -/
def a195145 : Act := { key := "Portaria 293/1995", title := "Portaria n.º 293/95 - Diário da República n.º 85/1995, Série I-B de 1995-04-10.", articles := [
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-10", refs := [{ act := "Portaria 293/1995", art := "18", sub := "", ctx := "decreto" }, { act := "Portaria 293/1995", art := "57", sub := "", ctx := "decreto" }, { act := "Portaria 293/1995", art := "58", sub := "", ctx := "decreto" }] }
] }

/-- RAR 23/1995: Resolução da Assembleia da República n.º 23/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11. -/
def a195155 : Act := { key := "RAR 23/1995", title := "Resolução da Assembleia da República n.º 23/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-11", refs := [] }
] }

/-- RAR 22/1995: Resolução da Assembleia da República n.º 22/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11. -/
def a195158 : Act := { key := "RAR 22/1995", title := "Resolução da Assembleia da República n.º 22/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-11", refs := [{ act := "RAR 22/1995", art := "4", sub := "n3", ctx := "decreto" }, { act := "RAR 22/1995", art := "6", sub := "n3", ctx := "decreto" }, { act := "RAR 22/1995", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 22/1995", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-11", refs := [] }
] }

/-- DL 68/1995: Decreto-Lei n.º 68/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11. -/
def a195159 : Act := { key := "DL 68/1995", title := "Decreto-Lei n.º 68/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-11", refs := [{ act := "Lei 11/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-11", refs := [{ act := "DL 68/1995", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-11", refs := [{ act := "DL 68/1995", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-11", refs := [{ act := "DL 68/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 68/1995", art := "4", sub := "n1", ctx := "decreto" }, { act := "DL 68/1995", art := "9", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-11", refs := [{ act := "DL 68/1995", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-11", refs := [{ act := "DL 68/1995", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 68/1995", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-11", refs := [{ act := "DL 68/1995", art := "1", sub := "", ctx := "decreto" }, { act := "DL 68/1995", art := "4", sub := "n1", ctx := "decreto" }, { act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-11", refs := [{ act := "DL 68/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 68/1995", art := "4", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-11", refs := [] }
] }

/-- DL 69/1995: Decreto-Lei n.º 69/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11. -/
def a195160 : Act := { key := "DL 69/1995", title := "Decreto-Lei n.º 69/95 - Diário da República n.º 86/1995, Série I-A de 1995-04-11.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-11", refs := [] }
] }

/-- DL 70/1995: Decreto-Lei n.º 70/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15. -/
def a195182 : Act := { key := "DL 70/1995", title := "Decreto-Lei n.º 70/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-15", refs := [{ act := "DL 2/1998", art := "85", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-15", refs := [] }
] }

/-- DL 71/1995: Decreto-Lei n.º 71/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15. -/
def a195183 : Act := { key := "DL 71/1995", title := "Decreto-Lei n.º 71/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-15", refs := [{ act := "Lei 6/1991", art := "12", sub := "n1", ctx := "" }, { act := "Lei 6/1991", art := "12", sub := "n2", ctx := "" }, { act := "Lei 6/1991", art := "20", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-15", refs := [{ act := "Lei 6/1991", art := "12", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-15", refs := [] }
] }

/-- Decreto 6/1995: Decreto n.º 6/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15. -/
def a195184 : Act := { key := "Decreto 6/1995", title := "Decreto n.º 6/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-15", refs := [] }
] }

/-- Decreto 7/1995: Decreto n.º 7/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15. -/
def a195185 : Act := { key := "Decreto 7/1995", title := "Decreto n.º 7/95 - Diário da República n.º 89/1995, Série I-A de 1995-04-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-15", refs := [] }
] }

/-- DL 73/1995: Decreto-Lei n.º 73/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19. -/
def a195202 : Act := { key := "DL 73/1995", title := "Decreto-Lei n.º 73/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1995-04-19", refs := [] }
] }

/-- Portaria 331/1995: Portaria n.º 331/95 - Diário da República n.º 92/1995, Série I-B de 1995-04-19. -/
def a195209 : Act := { key := "Portaria 331/1995", title := "Portaria n.º 331/95 - Diário da República n.º 92/1995, Série I-B de 1995-04-19.", articles := [
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-19", refs := [] }
] }

/-- DL 75/1995: Decreto-Lei n.º 75/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19. -/
def a195210 : Act := { key := "DL 75/1995", title := "Decreto-Lei n.º 75/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-04-19", refs := [] }
] }

/-- DL 74/1995: Decreto-Lei n.º 74/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19. -/
def a195211 : Act := { key := "DL 74/1995", title := "Decreto-Lei n.º 74/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "1995-04-19", refs := [] }
] }

/-- DL 76/1995: Decreto-Lei n.º 76/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19. -/
def a195212 : Act := { key := "DL 76/1995", title := "Decreto-Lei n.º 76/95 - Diário da República n.º 92/1995, Série I-A de 1995-04-19.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1995-04-19", refs := [] }
] }

/-- DRR 9/1995/M: Decreto Regulamentar Regional n.º 9/95/M - Diário da República n.º 92/1995, Série I-B de 1995-04-19. -/
def a195213 : Act := { key := "DRR 9/1995/M", title := "Decreto Regulamentar Regional n.º 9/95/M - Diário da República n.º 92/1995, Série I-B de 1995-04-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-04-19", refs := [{ act := "DRR 9/1995/M", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-04-19", refs := [{ act := "DRR 9/1995/M", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-19", refs := [{ act := "DRR 9/1995/M", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-04-19", refs := [{ act := "DL 353-A/1989", art := "37", sub := "n1", ctx := "" }, { act := "DL 353-A/1989", art := "37", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-04-19", refs := [{ act := "DL 427/1989", art := "31", sub := "", ctx := "" }, { act := "DL 427/1989", art := "32", sub := "", ctx := "" }, { act := "DL 323/1989", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-19", refs := [] }
] }

/-- DR 7/1995: Decreto Regulamentar n.º 7/95 - Diário da República n.º 93/1995, Série I-B de 1995-04-20. -/
def a195220 : Act := { key := "DR 7/1995", title := "Decreto Regulamentar n.º 7/95 - Diário da República n.º 93/1995, Série I-B de 1995-04-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-20", refs := [] }
] }

/-- DL 77/1995: Decreto-Lei n.º 77/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20. -/
def a195223 : Act := { key := "DL 77/1995", title := "Decreto-Lei n.º 77/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-20", refs := [{ act := "Lei 11/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-20", refs := [{ act := "DL 77/1995", art := "2", sub := "", ctx := "decreto" }, { act := "DL 77/1995", art := "2", sub := "n1", ctx := "decreto" }, { act := "DL 77/1995", art := "8", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-20", refs := [{ act := "DL 77/1995", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-20", refs := [{ act := "DL 77/1995", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-20", refs := [{ act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-20", refs := [{ act := "DL 77/1995", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-20", refs := [] }
] }

/-- Decreto 8/1995: Decreto n.º 8/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20. -/
def a195224 : Act := { key := "Decreto 8/1995", title := "Decreto n.º 8/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-20", refs := [] }
] }

/-- DL 79/1995: Decreto-Lei n.º 79/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20. -/
def a195226 : Act := { key := "DL 79/1995", title := "Decreto-Lei n.º 79/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-20", refs := [{ act := "DL 79/1995", art := "8", sub := "", ctx := "decreto" }, { act := "DL 69/1990", art := "20", sub := "", ctx := "" }] }
] }

/-- DL 78/1995: Decreto-Lei n.º 78/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20. -/
def a195227 : Act := { key := "DL 78/1995", title := "Decreto-Lei n.º 78/95 - Diário da República n.º 93/1995, Série I-A de 1995-04-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-20", refs := [] }
] }

/-- DLR 5/1995/A: Decreto Legislativo Regional n.º 5/95/A - Diário da República n.º 93/1995, Série I-A de 1995-04-20. -/
def a195228 : Act := { key := "DLR 5/1995/A", title := "Decreto Legislativo Regional n.º 5/95/A - Diário da República n.º 93/1995, Série I-A de 1995-04-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-20", refs := [{ act := "DL 69/1990", art := "32", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-20", refs := [] }
] }

/-- RCM 36/1995: Resolução do Conselho de Ministros n.º 36/95 - Diário da República n.º 94/1995, Série I-B de 1995-04-21. -/
def a195235 : Act := { key := "RCM 36/1995", title := "Resolução do Conselho de Ministros n.º 36/95 - Diário da República n.º 94/1995, Série I-B de 1995-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "11", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 36/1995", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 36/1995", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "8", sub := "", ctx := "decreto" }, { act := "RCM 36/1995", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 36/1995", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1995-04-21", refs := [] }
] }

/-- RCM 37/1995: Resolução do Conselho de Ministros n.º 37/95 - Diário da República n.º 94/1995, Série I-B de 1995-04-21. -/
def a195236 : Act := { key := "RCM 37/1995", title := "Resolução do Conselho de Ministros n.º 37/95 - Diário da República n.º 94/1995, Série I-B de 1995-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 37/1995", art := "5", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1995-04-21", refs := [{ act := "DR 25/1993", art := "4", sub := "", ctx := "" }, { act := "DR 25/1993", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 37/1995", art := "11", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 37/1995", art := "13", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1995-04-21", refs := [{ act := "RCM 37/1995", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1995-04-21", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1995-04-21", refs := [{ act := "DL 69/1990", art := "25", sub := "", ctx := "" }] }
] }

end PtLaw.Acts