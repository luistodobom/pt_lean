import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 275-C/2011: Portaria n.º 275-C/2011 - Diário da República n.º 191/2011, 1º Suplemento, Série I de 2011-10-04. -/
def a251189 : Act := { key := "Portaria 275-C/2011", title := "Portaria n.º 275-C/2011 - Diário da República n.º 191/2011, 1º Suplemento, Série I de 2011-10-04.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2011-10-04", refs := [] }
] }

/-- DL 105/2011: Decreto-Lei n.º 105/2011 - Diário da República n.º 192/2011, Série I de 2011-10-06. -/
def a251191 : Act := { key := "DL 105/2011", title := "Decreto-Lei n.º 105/2011 - Diário da República n.º 192/2011, Série I de 2011-10-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-06", refs := [] }
] }

/-- Portaria 276/2011: Portaria n.º 276/2011 - Diário da República n.º 196/2011, Série I de 2011-10-12. -/
def a251207 : Act := { key := "Portaria 276/2011", title := "Portaria n.º 276/2011 - Diário da República n.º 196/2011, Série I de 2011-10-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-12", refs := [] }
] }

/-- Lei 52/2011: Lei n.º 52/2011 - Diário da República n.º 197/2011, Série I de 2011-10-13. -/
def a251208 : Act := { key := "Lei 52/2011", title := "Lei n.º 52/2011 - Diário da República n.º 197/2011, Série I de 2011-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 91/2001", art := "76", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "5", sub := "n2", ctx := "anexo" }, { act := "Lei 52/2011", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "32", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "23", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "25", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "10-A", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "10-B", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "10-C", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "10-A", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "12-A", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "87", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-B", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "12-D", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-C", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "12-I", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-D", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "12-B", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "8", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-E", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "35", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "37", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-F", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "12-G", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "12-H", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "12-I", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "12-D", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "2", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "2", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "16-A", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "21-A", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "15", sub := "n1", ctx := "anexo" }, { act := "Lei 52/2011", art := "2", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "21-B", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "21-C", status := .inForce, vigor := "2011-10-13", refs := [{ act := "DL 558/1999", art := "11", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "21-D", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 3/2004", art := "41", sub := "", ctx := "" }, { act := "Lei 3/2004", art := "42", sub := "", ctx := "" }, { act := "DL 558/1999", art := "29", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "21-E", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "37", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "18", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "21", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 7/1998", art := "3", sub := "a", ctx := "" }, { act := "Lei 7/1998", art := "3", sub := "b", ctx := "" }] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "19", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "12-D", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "50-A", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "58", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "59", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "60", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "61", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "62", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "2", sub := "n1", ctx := "anexo" }, { act := "Lei 52/2011", art := "58", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "63", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "58", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "64", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "2", sub := "n1", ctx := "anexo" }, { act := "Lei 52/2011", art := "12-D", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "65", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "66", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "58", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "67", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "67-A", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "2", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "68", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "69", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "70", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "71", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "72", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "72-A", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "73", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "74", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "75", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "76", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "77", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 98/1997", art := "65", sub := "n2", ctx := "" }, { act := "Lei 98/1997", art := "65", sub := "n4", ctx := "" }, { act := "Lei 98/1997", art := "65", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "78", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "79", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "80", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "81", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "82", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "2", sub := "n6", ctx := "anexo" }, { act := "Lei 52/2011", art := "4", sub := "n2", ctx := "anexo" }, { act := "Lei 52/2011", art := "17", sub := "b", ctx := "anexo" }] },
    { ctx := "anexo", label := "83", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "5", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "84", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "85", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "86", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "37", sub := "n1/b", ctx := "anexo" }, { act := "Lei 52/2011", art := "87", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "88", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "87", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "88", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "89", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "90", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "91", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "86", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "92", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "93", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "94", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "95", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "96", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "anexo", label := "97", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "96", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "18", sub := "", ctx := "anexo" }, { act := "Lei 52/2011", art := "20", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "98", status := .inForce, vigor := "2011-10-13", refs := [{ act := "Lei 52/2011", art := "21-A", sub := "", ctx := "anexo" }] }
] }

/-- Portaria 277/2011: Portaria n.º 277/2011 - Diário da República n.º 197/2011, Série I de 2011-10-13. -/
def a251209 : Act := { key := "Portaria 277/2011", title := "Portaria n.º 277/2011 - Diário da República n.º 197/2011, Série I de 2011-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-13", refs := [] }
] }

/-- Portaria 277-A/2011: Portaria n.º 277-A/2011 - Diário da República n.º 197/2011, 1º Suplemento, Série I de 2011-10-13. -/
def a251210 : Act := { key := "Portaria 277-A/2011", title := "Portaria n.º 277-A/2011 - Diário da República n.º 197/2011, 1º Suplemento, Série I de 2011-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-13", refs := [] }
] }

/-- Lei 53/2011: Lei n.º 53/2011 - Diário da República n.º 198/2011, Série I de 2011-10-14. -/
def a251211 : Act := { key := "Lei 53/2011", title := "Lei n.º 53/2011 - Diário da República n.º 198/2011, Série I de 2011-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-14", refs := [{ act := "Lei 53/2011", art := "106", sub := "n3/m", ctx := "decreto" }, { act := "Lei 53/2011", art := "127", sub := "n5", ctx := "decreto" }, { act := "Lei 53/2011", art := "164", sub := "n1/b", ctx := "decreto" }, { act := "Lei 53/2011", art := "164", sub := "n1/c", ctx := "decreto" }, { act := "Lei 53/2011", art := "177", sub := "n4", ctx := "decreto" }, { act := "Lei 53/2011", art := "192", sub := "n2/c", ctx := "decreto" }, { act := "Lei 53/2011", art := "194", sub := "n5", ctx := "decreto" }, { act := "Lei 53/2011", art := "344", sub := "n3", ctx := "decreto" }, { act := "Lei 53/2011", art := "345", sub := "n4", ctx := "decreto" }, { act := "Lei 53/2011", art := "346", sub := "n6", ctx := "decreto" }, { act := "Lei 53/2011", art := "347", sub := "n5", ctx := "decreto" }, { act := "Lei 53/2011", art := "360", sub := "n2/f", ctx := "decreto" }, { act := "Lei 53/2011", art := "372", sub := "", ctx := "decreto" }, { act := "Lei 53/2011", art := "379", sub := "", ctx := "decreto" }, { act := "Lei 53/2011", art := "383", sub := "c", ctx := "decreto" }, { act := "Lei 53/2011", art := "384", sub := "d", ctx := "decreto" }, { act := "Lei 53/2011", art := "366-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-14", refs := [{ act := "Lei 53/2011", art := "366-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-14", refs := [{ act := "Lei 53/2011", art := "106", sub := "n3/m", ctx := "decreto" }, { act := "Lei 53/2011", art := "127", sub := "n5", ctx := "decreto" }, { act := "Lei 53/2011", art := "177", sub := "n4", ctx := "decreto" }, { act := "Lei 53/2011", art := "192", sub := "n2/c", ctx := "decreto" }] }
] }

/-- Portaria 278/2011: Portaria n.º 278/2011 - Diário da República n.º 198/2011, Série I de 2011-10-14. -/
def a251212 : Act := { key := "Portaria 278/2011", title := "Portaria n.º 278/2011 - Diário da República n.º 198/2011, Série I de 2011-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-14", refs := [] }
] }

/-- RAR 128/2011: Resolução da Assembleia da República n.º 128/2011 - Diário da República n.º 199/2011, Série I de 2011-10-17. -/
def a251219 : Act := { key := "RAR 128/2011", title := "Resolução da Assembleia da República n.º 128/2011 - Diário da República n.º 199/2011, Série I de 2011-10-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "11", sub := "n3", ctx := "decreto" }, { act := "RAR 128/2011", art := "11", sub := "n4", ctx := "decreto" }, { act := "RAR 128/2011", art := "11", sub := "n5", ctx := "decreto" }, { act := "RAR 128/2011", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "8", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "25", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2011-10-17", refs := [{ act := "RAR 128/2011", art := "8", sub := "", ctx := "decreto" }, { act := "RAR 128/2011", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2011-10-17", refs := [] }
] }

/-- Portaria 280/2011: Portaria n.º 280/2011 - Diário da República n.º 199/2011, Série I de 2011-10-17. -/
def a251227 : Act := { key := "Portaria 280/2011", title := "Portaria n.º 280/2011 - Diário da República n.º 199/2011, Série I de 2011-10-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-17", refs := [] }
] }

/-- Portaria 281/2011: Portaria n.º 281/2011 - Diário da República n.º 199/2011, Série I de 2011-10-17. -/
def a251228 : Act := { key := "Portaria 281/2011", title := "Portaria n.º 281/2011 - Diário da República n.º 199/2011, Série I de 2011-10-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-17", refs := [{ act := "Portaria 281/2011", art := "14", sub := "n2", ctx := "decreto" }, { act := "Portaria 281/2011", art := "14", sub := "n3", ctx := "decreto" }] }
] }

/-- DRR 22/2011/A: Decreto Regulamentar Regional n.º 22/2011/A - Diário da República n.º 200/2011, Série I de 2011-10-18. -/
def a251232 : Act := { key := "DRR 22/2011/A", title := "Decreto Regulamentar Regional n.º 22/2011/A - Diário da República n.º 200/2011, Série I de 2011-10-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-10-18", refs := [{ act := "DRR 22/2011/A", art := "5", sub := "", ctx := "decreto" }, { act := "DRR 22/2011/A", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2011-10-18", refs := [{ act := "DRR 22/2011/A", art := "15", sub := "", ctx := "decreto" }, { act := "DRR 22/2011/A", art := "12", sub := "n1/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2011-10-18", refs := [{ act := "DRR 22/2011/A", art := "16", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2011-10-18", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2011-10-18", refs := [] }
] }

/-- Decreto 18/2011: Decreto n.º 18/2011 - Diário da República n.º 202/2011, Série I de 2011-10-20. -/
def a251245 : Act := { key := "Decreto 18/2011", title := "Decreto n.º 18/2011 - Diário da República n.º 202/2011, Série I de 2011-10-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-10-20", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-10-20", refs := [] }
] }

/-- Portaria 282/2011: Portaria n.º 282/2011 - Diário da República n.º 203/2011, Série I de 2011-10-21. -/
def a251249 : Act := { key := "Portaria 282/2011", title := "Portaria n.º 282/2011 - Diário da República n.º 203/2011, Série I de 2011-10-21.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2011-10-21", refs := [{ act := "Lei 2/2014", art := "47", sub := "", ctx := "" }] }
] }

/-- DL 106/2011: Decreto-Lei n.º 106/2011 - Diário da República n.º 203/2011, Série I de 2011-10-21. -/
def a251250 : Act := { key := "DL 106/2011", title := "Decreto-Lei n.º 106/2011 - Diário da República n.º 203/2011, Série I de 2011-10-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-21", refs := [] }
] }

/-- Portaria 283/2011: Portaria n.º 283/2011 - Diário da República n.º 204/2011, Série I de 2011-10-24. -/
def a251260 : Act := { key := "Portaria 283/2011", title := "Portaria n.º 283/2011 - Diário da República n.º 204/2011, Série I de 2011-10-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2011-10-24", refs := [{ act := "DL 396/2007", art := "9", sub := "n1/f", ctx := "" }, { act := "DL 396/2007", art := "3", sub := "c", ctx := "" }] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "1", sub := "n3", ctx := "anexo2" }, { act := "Portaria 283/2011", art := "1", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "9", sub := "", ctx := "anexo2" }, { act := "Portaria 283/2011", art := "13", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "17", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "17", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "10", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "11", sub := "n1", ctx := "anexo2" }, { act := "Portaria 283/2011", art := "11", sub := "n4", ctx := "anexo2" }, { act := "Portaria 283/2011", art := "17", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "7", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "6", sub := "n3", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "6", sub := "n3", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "1", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "1", sub := "n3", ctx := "anexo2" }, { act := "Portaria 283/2011", art := "1", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "34", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "35", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "36", status := .inForce, vigor := "2011-10-24", refs := [{ act := "DL 396/2007", art := "9", sub := "n5", ctx := "" }] },
    { ctx := "anexo2", label := "37", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "11", sub := "n4", ctx := "anexo2" }, { act := "Portaria 283/2011", art := "15", sub := "n1", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "38", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "39", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "40", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "41", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "42", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "43", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "44", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "45", status := .inForce, vigor := "2011-10-24", refs := [{ act := "Portaria 283/2011", art := "43", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "46", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "47", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "48", status := .inForce, vigor := "2011-10-24", refs := [{ act := "DL 396/2007", art := "19", sub := "n2", ctx := "" }] },
    { ctx := "anexo2", label := "49", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "50", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "51", status := .inForce, vigor := "2011-10-24", refs := [{ act := "DL 396/2007", art := "16", sub := "n2", ctx := "" }] },
    { ctx := "anexo2", label := "52", status := .inForce, vigor := "2011-10-24", refs := [] },
    { ctx := "anexo2", label := "53", status := .inForce, vigor := "2011-10-24", refs := [] }
] }

/-- DL 106-A/2011: Decreto-Lei n.º 106-A/2011 - Diário da República n.º 206/2011, 1º Suplemento, Série I de 2011-10-26. -/
def a251273 : Act := { key := "DL 106-A/2011", title := "Decreto-Lei n.º 106-A/2011 - Diário da República n.º 206/2011, 1º Suplemento, Série I de 2011-10-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-26", refs := [{ act := "DL 106-A/2011", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-26", refs := [{ act := "DL 106-A/2011", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-10-26", refs := [{ act := "DL 106-A/2011", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-10-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-10-26", refs := [{ act := "DL 486/1999", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-10-26", refs := [{ act := "DL 106-A/2011", art := "3", sub := "", ctx := "decreto" }, { act := "DL 106-A/2011", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-10-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-10-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-10-26", refs := [] }
] }

/-- Portaria 285/2011: Portaria n.º 285/2011 - Diário da República n.º 208/2011, Série I de 2011-10-28. -/
def a251287 : Act := { key := "Portaria 285/2011", title := "Portaria n.º 285/2011 - Diário da República n.º 208/2011, Série I de 2011-10-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-28", refs := [{ act := "DL 34/2011", art := "11", sub := "n6", ctx := "" }, { act := "DL 34/2011", art := "11", sub := "n1", ctx := "" }, { act := "DL 34/2011", art := "11", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-28", refs := [{ act := "DL 34/2011", art := "11", sub := "n9", ctx := "" }, { act := "DL 34/2011", art := "13", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-28", refs := [] }
] }

/-- DLR 25/2011/A: Decreto Legislativo Regional n.º 25/2011/A - Diário da República n.º 208/2011, Série I de 2011-10-28. -/
def a251288 : Act := { key := "DLR 25/2011/A", title := "Decreto Legislativo Regional n.º 25/2011/A - Diário da República n.º 208/2011, Série I de 2011-10-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-10-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-10-28", refs := [{ act := "DLR 7/2008/A", art := "2", sub := "", ctx := "" }, { act := "DLR 7/2008/A", art := "3", sub := "", ctx := "" }, { act := "DLR 7/2008/A", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-10-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-10-28", refs := [{ act := "DLR 25/2011/A", art := "2", sub := "", ctx := "decreto" }, { act := "DLR 7/2008/A", art := "15", sub := "n2", ctx := "" }, { act := "DLR 7/2008/A", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-10-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-10-28", refs := [] }
] }

/-- Portaria 286/2011: Portaria n.º 286/2011 - Diário da República n.º 209/2011, Série I de 2011-10-31. -/
def a251296 : Act := { key := "Portaria 286/2011", title := "Portaria n.º 286/2011 - Diário da República n.º 209/2011, Série I de 2011-10-31.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2011-10-31", refs := [] }
] }

/-- Portaria 287/2011: Portaria n.º 287/2011 - Diário da República n.º 209/2011, Série I de 2011-10-31. -/
def a251297 : Act := { key := "Portaria 287/2011", title := "Portaria n.º 287/2011 - Diário da República n.º 209/2011, Série I de 2011-10-31.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2011-10-31", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2011-10-31", refs := [] }
] }

/-- Portaria 288/2011: Portaria n.º 288/2011 - Diário da República n.º 211/2011, Série I de 2011-11-03. -/
def a251311 : Act := { key := "Portaria 288/2011", title := "Portaria n.º 288/2011 - Diário da República n.º 211/2011, Série I de 2011-11-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-03", refs := [] }
] }

/-- Portaria 289/2011: Portaria n.º 289/2011 - Diário da República n.º 211/2011, Série I de 2011-11-03. -/
def a251312 : Act := { key := "Portaria 289/2011", title := "Portaria n.º 289/2011 - Diário da República n.º 211/2011, Série I de 2011-11-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2011-11-03", refs := [] }
] }

/-- DL 106-B/2011: Decreto-Lei n.º 106-B/2011 - Diário da República n.º 211/2011, 1º Suplemento, Série I de 2011-11-03. -/
def a251313 : Act := { key := "DL 106-B/2011", title := "Decreto-Lei n.º 106-B/2011 - Diário da República n.º 211/2011, 1º Suplemento, Série I de 2011-11-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-03", refs := [{ act := "DL 486/1999", art := "20", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-03", refs := [{ act := "DL 106-B/2011", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-03", refs := [{ act := "DL 106-B/2011", art := "2", sub := "n4", ctx := "decreto" }, { act := "DL 106-B/2011", art := "6", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-03", refs := [{ act := "DL 486/1999", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-11-03", refs := [{ act := "DL 106-B/2011", art := "3", sub := "", ctx := "decreto" }, { act := "DL 106-B/2011", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-11-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-11-03", refs := [] }
] }

/-- Portaria 289-A/2011: Portaria n.º 289-A/2011 - Diário da República n.º 211/2011, 1º Suplemento, Série I de 2011-11-03. -/
def a251314 : Act := { key := "Portaria 289-A/2011", title := "Portaria n.º 289-A/2011 - Diário da República n.º 211/2011, 1º Suplemento, Série I de 2011-11-03.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "2011-11-03", refs := [] }
] }

/-- Portaria 290/2011: Portaria n.º 290/2011 - Diário da República n.º 212/2011, Série I de 2011-11-04. -/
def a251321 : Act := { key := "Portaria 290/2011", title := "Portaria n.º 290/2011 - Diário da República n.º 212/2011, Série I de 2011-11-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-04", refs := [{ act := "Lei 37/2011", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-04", refs := [{ act := "Lei 49/2009", art := "5", sub := "", ctx := "" }, { act := "Lei 37/2011", art := "24", sub := "n2", ctx := "" }, { act := "Lei 37/2011", art := "24", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-04", refs := [{ act := "Portaria 290/2011", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 290/2011", art := "3", sub := "n2", ctx := "decreto" }, { act := "Portaria 290/2011", art := "3", sub := "n3", ctx := "decreto" }, { act := "Portaria 290/2011", art := "3", sub := "n4", ctx := "decreto" }, { act := "Portaria 290/2011", art := "3", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-04", refs := [] }
] }

/-- Portaria 291/2011: Portaria n.º 291/2011 - Diário da República n.º 212/2011, Série I de 2011-11-04. -/
def a251322 : Act := { key := "Portaria 291/2011", title := "Portaria n.º 291/2011 - Diário da República n.º 212/2011, Série I de 2011-11-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-04", refs := [{ act := "Portaria 291/2011", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- DLR 26/2011/A: Decreto Legislativo Regional n.º 26/2011/A - Diário da República n.º 212/2011, Série I de 2011-11-04. -/
def a251323 : Act := { key := "DLR 26/2011/A", title := "Decreto Legislativo Regional n.º 26/2011/A - Diário da República n.º 212/2011, Série I de 2011-11-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2011-11-04", refs := [{ act := "DLR 26/2011/A", art := "29", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2011-11-04", refs := [{ act := "DLR 26/2011/A", art := "19", sub := "a", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "19", sub := "b", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "19", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2011-11-04", refs := [{ act := "DLR 26/2011/A", art := "24", sub := "a", ctx := "anexo" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2011-11-04", refs := [{ act := "DLR 26/2011/A", art := "24", sub := "a", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "24", sub := "b", ctx := "anexo" }] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2011-11-04", refs := [{ act := "DLR 26/2011/A", art := "29", sub := "n1/b", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/d", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/e", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/f", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/a", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/c", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/g", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/h", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/i", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/j", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/l", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/m", ctx := "anexo" }, { act := "DLR 26/2011/A", art := "29", sub := "n1/n", ctx := "anexo" }] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2011-11-04", refs := [] }
] }

/-- Portaria 291-A/2011: Portaria n.º 291-A/2011 - Diário da República n.º 212/2011, 1º Suplemento, Série I de 2011-11-04. -/
def a251324 : Act := { key := "Portaria 291-A/2011", title := "Portaria n.º 291-A/2011 - Diário da República n.º 212/2011, 1º Suplemento, Série I de 2011-11-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-04", refs := [] }
] }

/-- Portaria 292/2011: Portaria n.º 292/2011 - Diário da República n.º 214/2011, Série I de 2011-11-08. -/
def a251338 : Act := { key := "Portaria 292/2011", title := "Portaria n.º 292/2011 - Diário da República n.º 214/2011, Série I de 2011-11-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-08", refs := [] }
] }

/-- RCM 44-A/2011: Resolução do Conselho de Ministros n.º 44-A/2011 - Diário da República n.º 214/2011, 1º Suplemento, Série I de 2011-11-08. -/
def a251341 : Act := { key := "RCM 44-A/2011", title := "Resolução do Conselho de Ministros n.º 44-A/2011 - Diário da República n.º 214/2011, 1º Suplemento, Série I de 2011-11-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-08", refs := [{ act := "DL 106-A/2011", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-08", refs := [{ act := "DL 106-A/2011", art := "4", sub := "n2", ctx := "" }, { act := "DL 106-A/2011", art := "4", sub := "n3", ctx := "" }, { act := "RCM 44-A/2011", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-08", refs := [{ act := "DL 486/1999", art := "20", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-08", refs := [{ act := "DL 106-A/2011", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "1", sub := "n1", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "9", sub := "", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "2", sub := "n3", ctx := "decreto" }, { act := "DL 262/1986", art := "483", sub := "", ctx := "" }, { act := "DL 262/1986", art := "485", sub := "", ctx := "" }, { act := "RCM 44-A/2011", art := "3", sub := "n8", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "18", sub := "", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "7", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "7", sub := "n2/a", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "7", sub := "n2/b", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "7", sub := "n2/d", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "6", sub := "", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "5", sub := "", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2011-11-08", refs := [{ act := "DL 106-A/2011", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2011-11-08", refs := [{ act := "DL 486/1999", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "14", sub := "n1", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "14", sub := "n3", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "14", sub := "n4", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "16", sub := "n1", ctx := "decreto" }, { act := "RCM 44-A/2011", art := "17", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2011-11-08", refs := [{ act := "RCM 44-A/2011", art := "17", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2011-11-08", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2011-11-08", refs := [{ act := "Lei 11/1990", art := "20", sub := "", ctx := "" }, { act := "Lei 11/1990", art := "20", sub := "n3", ctx := "" }] }
] }

/-- Portaria 293/2011: Portaria n.º 293/2011 - Diário da República n.º 216/2011, Série I de 2011-11-10. -/
def a251353 : Act := { key := "Portaria 293/2011", title := "Portaria n.º 293/2011 - Diário da República n.º 216/2011, Série I de 2011-11-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-10", refs := [] }
] }

/-- DLR 27/2011/A: Decreto Legislativo Regional n.º 27/2011/A - Diário da República n.º 217/2011, Série I de 2011-11-11. -/
def a251370 : Act := { key := "DLR 27/2011/A", title := "Decreto Legislativo Regional n.º 27/2011/A - Diário da República n.º 217/2011, Série I de 2011-11-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "11-A", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "1", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "2", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "3", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "4", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "5", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "6", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "7", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "8", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "9", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "10", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "11", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "12", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "13", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "14", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "15", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "16", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "17", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "18", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "19", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "20", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "21", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "22", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "23", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "24", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "25", status := .revoked, vigor := "2011-11-11", refs := [] },
    { ctx := "anexo2", label := "26", status := .revoked, vigor := "2011-11-11", refs := [] }
] }

/-- DRR 8/2011/M: Decreto Regulamentar Regional n.º 8/2011/M - Diário da República n.º 218/2011, Série I de 2011-11-14. -/
def a251375 : Act := { key := "DRR 8/2011/M", title := "Decreto Regulamentar Regional n.º 8/2011/M - Diário da República n.º 218/2011, Série I de 2011-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2011-11-14", refs := [{ act := "DRR 8/2011/M", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2011-11-14", refs := [] }
] }

/-- Portaria 294/2011: Portaria n.º 294/2011 - Diário da República n.º 218/2011, Série I de 2011-11-14. -/
def a251379 : Act := { key := "Portaria 294/2011", title := "Portaria n.º 294/2011 - Diário da República n.º 218/2011, Série I de 2011-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-14", refs := [] }
] }

/-- Lei 55/2011: Lei n.º 55/2011 - Diário da República n.º 219/2011, Série I de 2011-11-15. -/
def a251393 : Act := { key := "Lei 55/2011", title := "Lei n.º 55/2011 - Diário da República n.º 219/2011, Série I de 2011-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "2011-11-15", refs := [] }
] }

/-- Lei 56/2011: Lei n.º 56/2011 - Diário da República n.º 219/2011, Série I de 2011-11-15. -/
def a251394 : Act := { key := "Lei 56/2011", title := "Lei n.º 56/2011 - Diário da República n.º 219/2011, Série I de 2011-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-15", refs := [] }
] }

/-- Portaria 295/2011: Portaria n.º 295/2011 - Diário da República n.º 219/2011, Série I de 2011-11-15. -/
def a251395 : Act := { key := "Portaria 295/2011", title := "Portaria n.º 295/2011 - Diário da República n.º 219/2011, Série I de 2011-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-15", refs := [{ act := "Lei 46/1985", art := "11", sub := "", ctx := "" }, { act := "Lei 46/1985", art := "12", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-15", refs := [{ act := "Lei 46/1985", art := "12", sub := "n3", ctx := "" }, { act := "Lei 46/1985", art := "12", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-15", refs := [{ act := "Lei 46/1985", art := "12", sub := "n4", ctx := "" }, { act := "DL 13/1986", art := "3", sub := "", ctx := "" }, { act := "Lei 46/1985", art := "11", sub := "", ctx := "" }, { act := "Lei 46/1985", art := "12", sub := "n1", ctx := "" }, { act := "Portaria 295/2011", art := "1", sub := "", ctx := "decreto" }, { act := "Portaria 295/2011", art := "2", sub := "", ctx := "decreto" }, { act := "Portaria 295/2011", art := "3", sub := "n1", ctx := "decreto" }] }
] }

/-- Portaria 296/2011: Portaria n.º 296/2011 - Diário da República n.º 220/2011, Série I de 2011-11-16. -/
def a251398 : Act := { key := "Portaria 296/2011", title := "Portaria n.º 296/2011 - Diário da República n.º 220/2011, Série I de 2011-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-16", refs := [{ act := "Lei 53/2006", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-16", refs := [] }
] }

/-- Portaria 297/2011: Portaria n.º 297/2011 - Diário da República n.º 220/2011, Série I de 2011-11-16. -/
def a251399 : Act := { key := "Portaria 297/2011", title := "Portaria n.º 297/2011 - Diário da República n.º 220/2011, Série I de 2011-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-16", refs := [{ act := "DL 140/2006", art := "50", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-16", refs := [] }
] }

/-- DL 107/2011: Decreto-Lei n.º 107/2011 - Diário da República n.º 220/2011, Série I de 2011-11-16. -/
def a251400 : Act := { key := "DL 107/2011", title := "Decreto-Lei n.º 107/2011 - Diário da República n.º 220/2011, Série I de 2011-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-16", refs := [] }
] }

/-- DLR 30/2011/A: Decreto Legislativo Regional n.º 30/2011/A - Diário da República n.º 220/2011, Série I de 2011-11-16. -/
def a251402 : Act := { key := "DLR 30/2011/A", title := "Decreto Legislativo Regional n.º 30/2011/A - Diário da República n.º 220/2011, Série I de 2011-11-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2011-11-16", refs := [{ act := "DLR 30/2011/A", art := "2", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2011-11-16", refs := [{ act := "DLR 30/2011/A", art := "1", sub := "", ctx := "anexo" }, { act := "DLR 30/2011/A", art := "2", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2011-11-16", refs := [{ act := "DLR 30/2011/A", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2011-11-16", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2011-11-16", refs := [] }
] }

/-- DL 108/2011: Decreto-Lei n.º 108/2011 - Diário da República n.º 221/2011, Série I de 2011-11-17. -/
def a251403 : Act := { key := "DL 108/2011", title := "Decreto-Lei n.º 108/2011 - Diário da República n.º 221/2011, Série I de 2011-11-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-17", refs := [{ act := "DL 108/2011", art := "3", sub := "n2", ctx := "decreto" }, { act := "DL 108/2011", art := "3", sub := "n3", ctx := "decreto" }, { act := "DL 108/2011", art := "3", sub := "n4", ctx := "decreto" }, { act := "DL 108/2011", art := "3", sub := "n5", ctx := "decreto" }, { act := "DL 108/2011", art := "5", sub := "", ctx := "decreto" }, { act := "DL 19/2010", art := "2", sub := "", ctx := "" }, { act := "DL 108/2011", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-17", refs := [{ act := "DL 219/2007", art := "3", sub := "n3", ctx := "" }, { act := "Lei 12-A/2008", art := "37", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-17", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-17", refs := [] }
] }

/-- DL 109/2011: Decreto-Lei n.º 109/2011 - Diário da República n.º 222/2011, Série I de 2011-11-18. -/
def a251406 : Act := { key := "DL 109/2011", title := "Decreto-Lei n.º 109/2011 - Diário da República n.º 222/2011, Série I de 2011-11-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-18", refs := [{ act := "DL 237-B/2006", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-18", refs := [] }
] }

/-- Portaria 298/2011: Portaria n.º 298/2011 - Diário da República n.º 222/2011, Série I de 2011-11-18. -/
def a251407 : Act := { key := "Portaria 298/2011", title := "Portaria n.º 298/2011 - Diário da República n.º 222/2011, Série I de 2011-11-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-18", refs := [] }
] }

/-- DLR 31/2011/A: Decreto Legislativo Regional n.º 31/2011/A - Diário da República n.º 223/2011, Série I de 2011-11-21. -/
def a251408 : Act := { key := "DLR 31/2011/A", title := "Decreto Legislativo Regional n.º 31/2011/A - Diário da República n.º 223/2011, Série I de 2011-11-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-11-21", refs := [{ act := "DLR 31/2011/A", art := "7", sub := "n1", ctx := "decreto" }] }
] }

/-- DRR 23/2011/A: Decreto Regulamentar Regional n.º 23/2011/A - Diário da República n.º 223/2011, Série I de 2011-11-21. -/
def a251409 : Act := { key := "DRR 23/2011/A", title := "Decreto Regulamentar Regional n.º 23/2011/A - Diário da República n.º 223/2011, Série I de 2011-11-21.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "27", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "28", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "29", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "30", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "31", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "32", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "33", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "34", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "35", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "36", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "37", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "38", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "39", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "40", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "41", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "42", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "43", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "44", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "45", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "46", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "47", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "48", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "49", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "50", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "51", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "52", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "53", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "54", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "55", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "56", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "57", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "58", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "59", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "60", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "61", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "62", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "63", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "64", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "65", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "66", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "67", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "68", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "69", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "70", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "71", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "72", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "73", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "74", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "75", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "76", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "77", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "78", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "79", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "80", status := .revoked, vigor := "2011-11-21", refs := [] },
    { ctx := "anexo", label := "81", status := .revoked, vigor := "2011-11-21", refs := [] }
] }

/-- DRR 24/2011/A: Decreto Regulamentar Regional n.º 24/2011/A - Diário da República n.º 225/2011, Série I de 2011-11-23. -/
def a251416 : Act := { key := "DRR 24/2011/A", title := "Decreto Regulamentar Regional n.º 24/2011/A - Diário da República n.º 225/2011, Série I de 2011-11-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DL 46/2009", art := "97", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DRR 24/2011/A", art := "3", sub := "n1/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DL 309/1993", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 29/2004/A", art := "10", sub := "n3", ctx := "" }, { act := "Lei 107/2001", art := "15", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 18/2009/A", art := "10", sub := "", ctx := "" }, { act := "DLR 18/2009/A", art := "10", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 16/2011/A", art := "12", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 16/2011/A", art := "14", sub := "", ctx := "" }, { act := "DLR 16/2011/A", art := "36", sub := "", ctx := "" }, { act := "DLR 16/2011/A", art := "39", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 16/2011/A", art := "12", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 16/2011/A", art := "11", sub := "", ctx := "" }, { act := "DLR 16/2011/A", art := "14", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 16/2011/A", art := "8", sub := "", ctx := "" }, { act := "DLR 16/2011/A", art := "8", sub := "n4/d", ctx := "" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DRR 24/2011/A", art := "40", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DLR 16/2011/A", art := "12", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DRR 24/2011/A", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2011-11-23", refs := [{ act := "DRR 24/2011/A", art := "2", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2011-11-23", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2011-11-23", refs := [] }
] }

/-- Portaria 299/2011: Portaria n.º 299/2011 - Diário da República n.º 226/2011, Série I de 2011-11-24. -/
def a251419 : Act := { key := "Portaria 299/2011", title := "Portaria n.º 299/2011 - Diário da República n.º 226/2011, Série I de 2011-11-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2011-11-24", refs := [{ act := "Portaria 299/2011", art := "7", sub := "", ctx := "decreto" }] }
] }

/-- DLR 32/2011/A: Decreto Legislativo Regional n.º 32/2011/A - Diário da República n.º 226/2011, Série I de 2011-11-24. -/
def a251420 : Act := { key := "DLR 32/2011/A", title := "Decreto Legislativo Regional n.º 32/2011/A - Diário da República n.º 226/2011, Série I de 2011-11-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "27", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "28", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "29", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "30", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "31", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "32", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "33", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "34", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "35", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "36", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "37", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "38", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "39", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "40", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "41", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "42", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "43", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "44", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "45", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "46", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "47", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "48", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "49", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "50", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "51", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "52", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "53", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "54", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "55", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "56", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "57", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "58", status := .revoked, vigor := "2011-11-24", refs := [] },
    { ctx := "anexo", label := "59", status := .revoked, vigor := "2011-11-24", refs := [] }
] }

/-- DL 110/2011: Decreto-Lei n.º 110/2011 - Diário da República n.º 227/2011, Série I de 2011-11-25. -/
def a251424 : Act := { key := "DL 110/2011", title := "Decreto-Lei n.º 110/2011 - Diário da República n.º 227/2011, Série I de 2011-11-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-25", refs := [] }
] }

/-- Lei 58/2011: Lei n.º 58/2011 - Diário da República n.º 228/2011, Série I de 2011-11-28. -/
def a251434 : Act := { key := "Lei 58/2011", title := "Lei n.º 58/2011 - Diário da República n.º 228/2011, Série I de 2011-11-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "5", sub := "n6", ctx := "decreto" }, { act := "Lei 58/2011", art := "5", sub := "n12", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/c", ctx := "decreto" }, { act := "Lei 58/2011", art := "3", sub := "n2/c/i", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/d", ctx := "decreto" }, { act := "Lei 58/2011", art := "3", sub := "n2/c/i", ctx := "decreto" }, { act := "Lei 58/2011", art := "6", sub := "", ctx := "decreto" }, { act := "DL 345/1998", art := "4", sub := "", ctx := "" }, { act := "DL 345/1998", art := "12", sub := "", ctx := "" }, { act := "Lei 58/2011", art := "7", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/e", ctx := "decreto" }, { act := "Lei 58/2011", art := "199-A", sub := "n1/b", ctx := "decreto" }, { act := "Lei 58/2011", art := "199-A", sub := "n1/c", ctx := "decreto" }, { act := "Lei 58/2011", art := "48", sub := "", ctx := "decreto" }, { act := "Lei 58/2011", art := "189", sub := "", ctx := "decreto" }, { act := "Lei 58/2011", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/f", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/g", ctx := "decreto" }, { act := "Lei 58/2011", art := "2", sub := "n4", ctx := "decreto" }, { act := "Lei 58/2011", art := "5", sub := "n11/h", ctx := "decreto" }, { act := "Lei 58/2011", art := "3", sub := "n2/b", ctx := "decreto" }, { act := "Lei 58/2011", art := "3", sub := "n2/d", ctx := "decreto" }, { act := "Lei 58/2011", art := "3", sub := "n2/g", ctx := "decreto" }, { act := "Lei 58/2011", art := "3", sub := "n2/m", ctx := "decreto" }, { act := "Lei 58/2011", art := "4", sub := "n5", ctx := "decreto" }, { act := "Lei 58/2011", art := "5", sub := "n4/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/h", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 15/2002", art := "128", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-11-28", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 58/2011", art := "1", sub := "n2/k", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-11-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2011-11-28", refs := [] }
] }

/-- Lei 59/2011: Lei n.º 59/2011 - Diário da República n.º 228/2011, Série I de 2011-11-28. -/
def a251435 : Act := { key := "Lei 59/2011", title := "Lei n.º 59/2011 - Diário da República n.º 228/2011, Série I de 2011-11-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 59/2011", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-28", refs := [{ act := "Lei 59/2011", art := "1", sub := "", ctx := "decreto" }, { act := "Lei 59/2011", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-28", refs := [] }
] }

/-- Lei 60/2011: Lei n.º 60/2011 - Diário da República n.º 228/2011, Série I de 2011-11-28. -/
def a251440 : Act := { key := "Lei 60/2011", title := "Lei n.º 60/2011 - Diário da República n.º 228/2011, Série I de 2011-11-28.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2011-11-28", refs := [] }
] }

/-- DL 112/2011: Decreto-Lei n.º 112/2011 - Diário da República n.º 229/2011, Série I de 2011-11-29. -/
def a251444 : Act := { key := "DL 112/2011", title := "Decreto-Lei n.º 112/2011 - Diário da República n.º 229/2011, Série I de 2011-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2011-11-29", refs := [] }
] }

/-- DL 113-A/2011: Decreto-Lei n.º 113-A/2011 - Diário da República n.º 229/2011, 1º Suplemento, Série I de 2011-11-29. -/
def a251447 : Act := { key := "DL 113-A/2011", title := "Decreto-Lei n.º 113-A/2011 - Diário da República n.º 229/2011, 1º Suplemento, Série I de 2011-11-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-29", refs := [{ act := "DL 113-A/2011", art := "3", sub := "a", ctx := "decreto" }, { act := "DL 113-A/2011", art := "3", sub := "b", ctx := "decreto" }, { act := "DL 113-A/2011", art := "3", sub := "c", ctx := "decreto" }, { act := "DL 113-A/2011", art := "3", sub := "h", ctx := "decreto" }, { act := "Lei 3/1999", art := "71", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-11-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-11-29", refs := [] }
] }

/-- LO 1/2011: Lei Orgânica n.º 1/2011 - Diário da República n.º 230/2011, Série I de 2011-11-30. -/
def a251452 : Act := { key := "LO 1/2011", title := "Lei Orgânica n.º 1/2011 - Diário da República n.º 230/2011, Série I de 2011-11-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2011-11-30", refs := [] }
] }

/-- Portaria 300/2011: Portaria n.º 300/2011 - Diário da República n.º 230/2011, Série I de 2011-11-30. -/
def a251453 : Act := { key := "Portaria 300/2011", title := "Portaria n.º 300/2011 - Diário da República n.º 230/2011, Série I de 2011-11-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2011-11-30", refs := [] }
] }

/-- DL 114/2011: Decreto-Lei n.º 114/2011 - Diário da República n.º 230/2011, Série I de 2011-11-30. -/
def a251454 : Act := { key := "DL 114/2011", title := "Decreto-Lei n.º 114/2011 - Diário da República n.º 230/2011, Série I de 2011-11-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "8", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "9", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "10", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "11", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "12", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "13", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "14", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "15", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "16", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "17", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "18", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "19", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "20", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "21", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "22", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "23", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "24", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "25", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "26", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "27", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "28", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "29", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "30", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "31", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "32", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "33", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "34", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "35", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "36", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "37", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "38", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "39", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "40", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "41", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "42", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "43", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "44", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "45", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "46", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "47", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "48", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "49", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "50", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "51", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "52", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "53", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "54", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "55", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "56", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "57", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "58", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "59", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "60", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "61", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "62", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "63", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "64", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "65", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "66", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "67", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "68", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "69", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "70", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "71", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "72", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "73", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "74", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "75", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "76", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "77", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "78", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "79", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "80", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "81", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "82", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "83", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "84", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "85", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "86", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "87", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "88", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "89", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "90", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "91", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "92", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "93", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "94", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "95", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "96", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "97", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "98", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "99", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "100", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "101", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "102", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "103", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "104", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "105", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "106", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "107", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "108", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "109", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "110", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "111", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "112", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "113", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "114", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "115", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "116", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "117", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "118", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "119", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "120", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "121", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "122", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "123", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "124", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "125", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "126", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "127", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "128", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "129", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "130", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "131", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "132", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "133", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "134", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "135", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "136", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "137", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "138", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "139", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "140", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "141", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "142", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "143", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "144", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "145", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "146", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "147", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "148", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "149", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "150", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "151", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "152", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "153", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "154", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "155", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "156", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "157", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "158", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "159", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "160", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "161", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "162", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "163", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "164", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "165", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "166", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo2", label := "167", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "8", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "9", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "10", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "11", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "12", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "13", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "14", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "15", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo3", label := "16", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "8", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "9", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "10", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "11", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "12", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "13", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "14", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "15", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "16", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "17", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "18", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "19", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "20", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "21", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "22", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "23", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "24", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "25", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "26", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "27", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "28", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo4", label := "29", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "8", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "9", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "10", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "11", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "12", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "13", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "14", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "15", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "16", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "17", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "18", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "19", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "20", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "21", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "22", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "23", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "24", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "25", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "26", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "27", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "28", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "29", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "30", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "31", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "32", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "33", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "34", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "35", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "36", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "37", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "38", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "39", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "40", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "41", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "42", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo5", label := "43", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "8", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "9", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "10", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "11", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "12", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "13", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo6", label := "14", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "8", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "9", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "10", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "11", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "12", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "13", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "14", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "15", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "16", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "17", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "18", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "19", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "20", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "21", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "22", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "23", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "24", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "25", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "26", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "27", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "28", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "29", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "30", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "31", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "32", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "32-A", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "32-B", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "33", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "34", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "35", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "36", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "37", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "38", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo7", label := "39", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo8", label := "1", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo8", label := "2", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo8", label := "3", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo8", label := "4", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo8", label := "5", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo8", label := "6", status := .revoked, vigor := "2011-11-30", refs := [] },
    { ctx := "anexo8", label := "7", status := .revoked, vigor := "2011-11-30", refs := [] }
] }

/-- Lei 60-A/2011: Lei n.º 60-A/2011 - Diário da República n.º 230/2011, 1º Suplemento, Série I de 2011-11-30. -/
def a251455 : Act := { key := "Lei 60-A/2011", title := "Lei n.º 60-A/2011 - Diário da República n.º 230/2011, 1º Suplemento, Série I de 2011-11-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2011-11-30", refs := [{ act := "DL 287/2003", art := "62", sub := "", ctx := "" }, { act := "DL 137/2010", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2011-11-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2011-11-30", refs := [{ act := "DL 287/2003", art := "15", sub := "n1", ctx := "" }, { act := "DL 287/2003", art := "15", sub := "n3", ctx := "" }, { act := "DL 287/2003", art := "15", sub := "n6", ctx := "" }, { act := "DL 287/2003", art := "15", sub := "n8", ctx := "" }] }
] }

end PtLaw.Acts