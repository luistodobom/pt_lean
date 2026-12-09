import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Lei 12/1991: Lei n.º 12/91 - Diário da República n.º 116/1991, Série I-A de 1991-05-21. -/
def a179721 : Act := { key := "Lei 12/1991", title := "Lei n.º 12/91 - Diário da República n.º 116/1991, Série I-A de 1991-05-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "11", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "17", sub := "a", ctx := "decreto" }, { act := "Lei 12/1991", art := "17", sub := "b", ctx := "decreto" }, { act := "Lei 12/1991", art := "17", sub := "c", ctx := "decreto" }, { act := "Lei 12/1991", art := "17", sub := "d", ctx := "decreto" }, { act := "Lei 12/1991", art := "25", sub := "", ctx := "decreto" }, { act := "Lei 12/1991", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-05-21", refs := [{ act := "DL 48/1995", art := "66", sub := "", ctx := "" }, { act := "DL 48/1995", art := "69", sub := "", ctx := "" }, { act := "DL 48/1995", art := "97", sub := "", ctx := "" }, { act := "Lei 12/1991", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "22", sub := "", ctx := "decreto" }, { act := "Lei 12/1991", art := "25", sub := "", ctx := "decreto" }, { act := "DL 48/1995", art := "97", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1991-05-21", refs := [{ act := "DL 48/1995", art := "83", sub := "", ctx := "" }, { act := "DL 48/1995", art := "90", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "17", sub := "", ctx := "decreto" }, { act := "DL 78/1987", art := "337", sub := "n6", ctx := "" }, { act := "Lei 12/1991", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1991-05-21", refs := [{ act := "Lei 12/1991", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1991-05-21", refs := [{ act := "DL 48/1995", art := "433", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1991-05-21", refs := [{ act := "DL 48/1995", art := "228", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1991-05-21", refs := [] }
] }

/-- DL 191/1991: Decreto-Lei n.º 191/91 - Diário da República n.º 116/1991, Série I-A de 1991-05-21. -/
def a179722 : Act := { key := "DL 191/1991", title := "Decreto-Lei n.º 191/91 - Diário da República n.º 116/1991, Série I-A de 1991-05-21.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-05-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-21", refs := [] }
] }

/-- Aviso 66/1991: Aviso n.º 66/91 - Diário da República n.º 117/1991, Série I-A de 1991-05-22. -/
def a179733 : Act := { key := "Aviso 66/1991", title := "Aviso n.º 66/91 - Diário da República n.º 117/1991, Série I-A de 1991-05-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "110", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "35", sub := "n2", ctx := "decreto" }, { act := "Aviso 66/1991", art := "12", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "57", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "86", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "52", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "34", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "11", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "33", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "33", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "41", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "39", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "41", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "34", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "35", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "107", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "55", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "63", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "55", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "57", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "80", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "83", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "85", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "77", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "79", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "81", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "76", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "43", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "1991-05-22", refs := [] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1991-05-22", refs := [{ act := "Aviso 66/1991", art := "1", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "2", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "3", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "4", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "5", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "5", sub := "n2", ctx := "decreto" }, { act := "Aviso 66/1991", art := "6", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "7", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "12", sub := "n2", ctx := "decreto" }, { act := "Aviso 66/1991", art := "8", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "9", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "10", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "12", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "11", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "13", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "14", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "15", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "16", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "17", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "18", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "19", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "20", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "21", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "22", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "23", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "24", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "25", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "26", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "27", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "29", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "28", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "30", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "31", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "32", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "33", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "34", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "35", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "36", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "37", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "38", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "59", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "39", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "40", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "41", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "42", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "43", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "44", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "45", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "46", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "47", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "48", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "49", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "50", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "51", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "52", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "53", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "54", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "55", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "56", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "57", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "58", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "60", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "61", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "62", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "63", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "64", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "65", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "66", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "67", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "69", sub := "", ctx := "decreto" }, { act := "Aviso 66/1991", art := "70", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 429/1991: Portaria n.º 429/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24. -/
def a179737 : Act := { key := "Portaria 429/1991", title := "Portaria n.º 429/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24.", articles := [
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1991-05-24", refs := [{ act := "DL 2/1998", art := "36", sub := "", ctx := "" }] }
] }

/-- Portaria 432/1991: Portaria n.º 432/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24. -/
def a179739 : Act := { key := "Portaria 432/1991", title := "Portaria n.º 432/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-05-24", refs := [] }
] }

/-- DR 29/1991: Decreto Regulamentar n.º 29/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24. -/
def a179740 : Act := { key := "DR 29/1991", title := "Decreto Regulamentar n.º 29/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-24", refs := [{ act := "DL 248/1985", art := "20", sub := "n5", ctx := "" }, { act := "DL 353-A/1989", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-24", refs := [{ act := "DR 29/1991", art := "4", sub := "", ctx := "" }, { act := "DR 29/1991", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-05-24", refs := [{ act := "DL 353-A/1989", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-24", refs := [{ act := "DL 123/1989", art := "3", sub := "", ctx := "" }, { act := "DL 23/1991", art := "15", sub := "n1", ctx := "" }, { act := "DL 23/1991", art := "22", sub := "", ctx := "" }, { act := "DL 23/1991", art := "17", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-24", refs := [] }
] }

/-- Portaria 425/1991: Portaria n.º 425/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24. -/
def a179742 : Act := { key := "Portaria 425/1991", title := "Portaria n.º 425/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "60", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "61", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "63", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "65", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "66", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "67", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "68", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "69", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "70", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "71", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "72", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "73", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "74", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "75", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "76", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "77", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "78", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "79", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "80", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "81", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "82", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "83", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "84", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "85", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "86", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "87", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "88", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "89", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "90", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "91", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "92", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "93", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "94", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "95", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "96", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "97", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "98", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "99", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "100", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "101", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "102", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "103", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "104", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "105", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "106", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "107", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "108", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "109", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "110", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "111", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "112", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "113", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "114", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "115", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "116", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "117", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "118", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "119", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "120", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "121", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "122", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "123", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "124", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "125", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "126", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "127", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "128", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "129", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "130", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "131", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "132", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "133", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "134", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "135", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "136", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "137", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "138", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "139", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "140", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "141", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "142", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "143", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "144", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "145", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "146", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "147", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "148", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "149", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "150", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "151", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "152", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "153", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "154", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "155", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "156", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "157", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "158", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "159", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "160", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "161", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "162", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "163", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "164", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "165", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "166", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "167", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "168", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "169", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "170", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "171", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "172", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "173", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "174", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "175", status := .revoked, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "176", status := .revoked, vigor := "1991-05-24", refs := [] }
] }

/-- Portaria 428/1991: Portaria n.º 428/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24. -/
def a179745 : Act := { key := "Portaria 428/1991", title := "Portaria n.º 428/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1991-05-24", refs := [] }
] }

/-- Portaria 431/1991: Portaria n.º 431/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24. -/
def a179746 : Act := { key := "Portaria 431/1991", title := "Portaria n.º 431/91 - Diário da República n.º 119/1991, Série I-B de 1991-05-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-05-24", refs := [{ act := "Portaria 431/1991", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-05-24", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-05-24", refs := [{ act := "Portaria 431/1991", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1991-05-24", refs := [{ act := "Portaria 431/1991", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-05-24", refs := [{ act := "Portaria 431/1991", art := "15", sub := "n2", ctx := "decreto" }, { act := "Portaria 431/1991", art := "15", sub := "n3", ctx := "decreto" }, { act := "Portaria 431/1991", art := "20", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-05-24", refs := [{ act := "Portaria 431/1991", art := "22", sub := "", ctx := "decreto" }, { act := "Portaria 431/1991", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-05-24", refs := [] }
] }

/-- DL 194/1991: Decreto-Lei n.º 194/91 - Diário da República n.º 120/1991, Série I-A de 1991-05-25. -/
def a179748 : Act := { key := "DL 194/1991", title := "Decreto-Lei n.º 194/91 - Diário da República n.º 120/1991, Série I-A de 1991-05-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1991-05-25", refs := [] }
] }

/-- DL 195/1991: Decreto-Lei n.º 195/91 - Diário da República n.º 120/1991, Série I-A de 1991-05-25. -/
def a179749 : Act := { key := "DL 195/1991", title := "Decreto-Lei n.º 195/91 - Diário da República n.º 120/1991, Série I-A de 1991-05-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-05-25", refs := [] }
] }

/-- DL 193/1991: Decreto-Lei n.º 193/91 - Diário da República n.º 120/1991, Série I-A de 1991-05-25. -/
def a179755 : Act := { key := "DL 193/1991", title := "Decreto-Lei n.º 193/91 - Diário da República n.º 120/1991, Série I-A de 1991-05-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-05-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-05-25", refs := [] }
] }

/-- DRR 11/1991/M: Decreto Regulamentar Regional n.º 11/91/M - Diário da República n.º 122/1991, Série I-B de 1991-05-28. -/
def a179784 : Act := { key := "DRR 11/1991/M", title := "Decreto Regulamentar Regional n.º 11/91/M - Diário da República n.º 122/1991, Série I-B de 1991-05-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-28", refs := [{ act := "DL 81/1991", art := "26", sub := "n5", ctx := "" }, { act := "DL 81/1991", art := "40", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-28", refs := [{ act := "DL 81/1991", art := "4", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-28", refs := [{ act := "DL 81/1991", art := "15", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-05-28", refs := [{ act := "DL 81/1991", art := "34", sub := "n3", ctx := "" }, { act := "DL 81/1991", art := "36", sub := "", ctx := "" }, { act := "DL 81/1991", art := "37", sub := "n4", ctx := "" }, { act := "DL 81/1991", art := "51", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-28", refs := [{ act := "DL 81/1991", art := "53", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-05-28", refs := [{ act := "DRR 11/1991/M", art := "7", sub := "", ctx := "decreto" }, { act := "DRR 11/1991/M", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-05-28", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-05-28", refs := [] }
] }

/-- RCM 17-A/1991: Resolução do Conselho de Ministros n.º 17-A/91 - Diário da República n.º 122/1991, 1º Suplemento, Série I-B de 1991-05-28. -/
def a179794 : Act := { key := "RCM 17-A/1991", title := "Resolução do Conselho de Ministros n.º 17-A/91 - Diário da República n.º 122/1991, 1º Suplemento, Série I-B de 1991-05-28.", articles := [
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-28", refs := [{ act := "Lei 11/1990", art := "13", sub := "n4", ctx := "" }, { act := "DL 182/1991", art := "15", sub := "n2", ctx := "" }, { act := "RCM 17-A/1991", art := "11", sub := "", ctx := "decreto" }, { act := "DL 182/1991", art := "15", sub := "n3", ctx := "" }, { act := "RCM 17-A/1991", art := "10", sub := "", ctx := "decreto" }, { act := "RCM 17-A/1991", art := "12", sub := "", ctx := "decreto" }, { act := "RCM 17-A/1991", art := "1", sub := "n3", ctx := "decreto" }, { act := "RCM 17-A/1991", art := "4", sub := "n3", ctx := "decreto" }, { act := "RCM 17-A/1991", art := "22", sub := "", ctx := "decreto" }, { act := "RCM 17-A/1991", art := "27", sub := "n4", ctx := "decreto" }, { act := "DL 182/1991", art := "7", sub := "", ctx := "" }, { act := "DL 182/1991", art := "8", sub := "n4", ctx := "" }, { act := "RCM 17-A/1991", art := "7", sub := "", ctx := "decreto" }, { act := "RCM 17-A/1991", art := "29", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 196/1991: Decreto-Lei n.º 196/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29. -/
def a179810 : Act := { key := "DL 196/1991", title := "Decreto-Lei n.º 196/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-29", refs := [{ act := "Lei 11/1990", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 196/1991", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 196/1991", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 262/1986", art := "486", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-05-29", refs := [] }
] }

/-- DL 201/1991: Decreto-Lei n.º 201/91 - Diário da República n.º 123/1991, 1º Suplemento, Série I-A de 1991-05-29. -/
def a179811 : Act := { key := "DL 201/1991", title := "Decreto-Lei n.º 201/91 - Diário da República n.º 123/1991, 1º Suplemento, Série I-A de 1991-05-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 201/1991", art := "1167", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 97/1970", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-29", refs := [] }
] }

/-- DLR 12/1991/M: Decreto Legislativo Regional n.º 12/91/M - Diário da República n.º 123/1991, Série I-A de 1991-05-29. -/
def a179812 : Act := { key := "DLR 12/1991/M", title := "Decreto Legislativo Regional n.º 12/91/M - Diário da República n.º 123/1991, Série I-A de 1991-05-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-29", refs := [] }
] }

/-- DL 197/1991: Decreto-Lei n.º 197/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29. -/
def a179813 : Act := { key := "DL 197/1991", title := "Decreto-Lei n.º 197/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 197/1991", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 197/1991", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 197/1991", art := "2", sub := "", ctx := "decreto" }, { act := "DL 197/1991", art := "3", sub := "", ctx := "decreto" }, { act := "DL 197/1991", art := "4", sub := "", ctx := "decreto" }, { act := "DL 197/1991", art := "5", sub := "", ctx := "decreto" }, { act := "DL 262/1986", art := "341", sub := "", ctx := "" }, { act := "DL 197/1991", art := "6", sub := "", ctx := "decreto" }, { act := "DL 197/1991", art := "7", sub := "", ctx := "decreto" }, { act := "DL 197/1991", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-05-29", refs := [{ act := "DL 262/1986", art := "399", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-05-29", refs := [] }
] }

/-- DL 198/1991: Decreto-Lei n.º 198/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29. -/
def a179814 : Act := { key := "DL 198/1991", title := "Decreto-Lei n.º 198/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-05-29", refs := [] }
] }

/-- DL 199/1991: Decreto-Lei n.º 199/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29. -/
def a179815 : Act := { key := "DL 199/1991", title := "Decreto-Lei n.º 199/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-05-29", refs := [] }
] }

/-- DL 200/1991: Decreto-Lei n.º 200/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29. -/
def a179816 : Act := { key := "DL 200/1991", title := "Decreto-Lei n.º 200/91 - Diário da República n.º 123/1991, Série I-A de 1991-05-29.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-05-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-05-29", refs := [] }
] }

/-- Portaria 468/1991: Portaria n.º 468/91 - Diário da República n.º 125/1991, Série I-B de 1991-06-01. -/
def a179857 : Act := { key := "Portaria 468/1991", title := "Portaria n.º 468/91 - Diário da República n.º 125/1991, Série I-B de 1991-06-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-06-01", refs := [{ act := "Portaria 468/1991", art := "5", sub := "b", ctx := "decreto" }, { act := "Portaria 468/1991", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-06-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-06-01", refs := [] }
] }

/-- Portaria 476/1991: Portaria n.º 476/91 - Diário da República n.º 126/1991, Série I-B de 1991-06-03. -/
def a179866 : Act := { key := "Portaria 476/1991", title := "Portaria n.º 476/91 - Diário da República n.º 126/1991, Série I-B de 1991-06-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-03", refs := [{ act := "DL 354/1988", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-03", refs := [{ act := "DL 354/1988", art := "19", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-06-03", refs := [{ act := "Portaria 476/1991", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-06-03", refs := [{ act := "Portaria 476/1991", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-06-03", refs := [{ act := "Portaria 476/1991", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-06-03", refs := [{ act := "Portaria 476/1991", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1991-06-03", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-06-03", refs := [{ act := "Portaria 476/1991", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-06-03", refs := [{ act := "Portaria 476/1991", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-06-03", refs := [] }
] }

/-- DR 30/1991: Decreto Regulamentar n.º 30/91 - Diário da República n.º 127/1991, Série I-B de 1991-06-04. -/
def a179869 : Act := { key := "DR 30/1991", title := "Decreto Regulamentar n.º 30/91 - Diário da República n.º 127/1991, Série I-B de 1991-06-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-04", refs := [] }
] }

/-- DL 202/1991: Decreto-Lei n.º 202/91 - Diário da República n.º 128/1991, Série I-A de 1991-06-05. -/
def a179893 : Act := { key := "DL 202/1991", title := "Decreto-Lei n.º 202/91 - Diário da República n.º 128/1991, Série I-A de 1991-06-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-05", refs := [{ act := "DL 202/1991", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-05", refs := [{ act := "DL 202/1991", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-06-05", refs := [{ act := "DL 202/1991", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-06-05", refs := [{ act := "DL 202/1991", art := "10", sub := "n1", ctx := "decreto" }, { act := "DL 202/1991", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-06-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-06-05", refs := [] }
] }

/-- DL 203/1991: Decreto-Lei n.º 203/91 - Diário da República n.º 128/1991, Série I-A de 1991-06-05. -/
def a179896 : Act := { key := "DL 203/1991", title := "Decreto-Lei n.º 203/91 - Diário da República n.º 128/1991, Série I-A de 1991-06-05.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-05", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-05", refs := [] }
] }

/-- Portaria 503/1991: Portaria n.º 503/91 - Diário da República n.º 128/1991, Série I-B de 1991-06-05. -/
def a179901 : Act := { key := "Portaria 503/1991", title := "Portaria n.º 503/91 - Diário da República n.º 128/1991, Série I-B de 1991-06-05.", articles := [
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-06-05", refs := [{ act := "Portaria 503/1991", art := "24", sub := "n5", ctx := "decreto" }] }
] }

/-- Portaria 504/1991: Portaria n.º 504/91 - Diário da República n.º 128/1991, Série I-B de 1991-06-05. -/
def a179903 : Act := { key := "Portaria 504/1991", title := "Portaria n.º 504/91 - Diário da República n.º 128/1991, Série I-B de 1991-06-05.", articles := [
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-06-05", refs := [{ act := "Portaria 504/1991", art := "24", sub := "n5", ctx := "decreto" }] }
] }

/-- DR 32/1991: Decreto Regulamentar n.º 32/91 - Diário da República n.º 129/1991, Série I-B de 1991-06-06. -/
def a179916 : Act := { key := "DR 32/1991", title := "Decreto Regulamentar n.º 32/91 - Diário da República n.º 129/1991, Série I-B de 1991-06-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-06", refs := [{ act := "DL 794/1976", art := "27", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-06", refs := [] }
] }

/-- DR 31/1991: Decreto Regulamentar n.º 31/91 - Diário da República n.º 129/1991, Série I-B de 1991-06-06. -/
def a179924 : Act := { key := "DR 31/1991", title := "Decreto Regulamentar n.º 31/91 - Diário da República n.º 129/1991, Série I-B de 1991-06-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-06", refs := [] }
] }

/-- DL 204/1991: Decreto-Lei n.º 204/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07. -/
def a179927 : Act := { key := "DL 204/1991", title := "Decreto-Lei n.º 204/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 353-A/1989", art := "32", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 248/1985", art := "34", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 204/1991", art := "4", sub := "", ctx := "decreto" }, { act := "DL 204/1991", art := "5", sub := "", ctx := "decreto" }] }
] }

/-- DL 206/1991: Decreto-Lei n.º 206/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07. -/
def a179928 : Act := { key := "DL 206/1991", title := "Decreto-Lei n.º 206/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-07", refs := [{ act := "Lei 38/1987", art := "80", sub := "a", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 206/1991", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-06-07", refs := [{ act := "Lei 38/1987", art := "8", sub := "n2", ctx := "" }, { act := "Lei 38/1987", art := "8", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 206/1991", art := "19", sub := "n2", ctx := "decreto" }, { act := "DL 206/1991", art := "19", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 206/1991", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1991-06-07", refs := [{ act := "Lei 24/1990", art := "3", sub := "n1", ctx := "" }, { act := "DL 480/1999", art := "144", sub := "", ctx := "" }, { act := "DL 480/1999", art := "147", sub := "", ctx := "" }, { act := "DL 480/1999", art := "150", sub := "", ctx := "" }, { act := "DL 480/1999", art := "151", sub := "", ctx := "" }, { act := "DL 480/1999", art := "153", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "4-A", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 206/1991", art := "2", sub := "n2", ctx := "decreto" }, { act := "DL 206/1991", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6-A", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "13-A", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "14-A", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "37-A", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 376/1987", art := "71", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-07", refs := [{ act := "Lei 38/1987", art := "79", sub := "b", ctx := "" }, { act := "Lei 38/1987", art := "63", sub := "", ctx := "" }] }
] }

/-- DR 33/1991: Decreto Regulamentar n.º 33/91 - Diário da República n.º 130/1991, Série I-B de 1991-06-07. -/
def a179933 : Act := { key := "DR 33/1991", title := "Decreto Regulamentar n.º 33/91 - Diário da República n.º 130/1991, Série I-B de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-06-07", refs := [] }
] }

/-- Portaria 515/1991: Portaria n.º 515/91 - Diário da República n.º 130/1991, Série I-B de 1991-06-07. -/
def a179937 : Act := { key := "Portaria 515/1991", title := "Portaria n.º 515/91 - Diário da República n.º 130/1991, Série I-B de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 53/1990", art := "18", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-07", refs := [] }
] }

/-- Portaria 517/1991: Portaria n.º 517/91 - Diário da República n.º 130/1991, Série I-B de 1991-06-07. -/
def a179939 : Act := { key := "Portaria 517/1991", title := "Portaria n.º 517/91 - Diário da República n.º 130/1991, Série I-B de 1991-06-07.", articles := [
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-06-07", refs := [] }
] }

/-- DL 208/1991: Decreto-Lei n.º 208/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07. -/
def a179946 : Act := { key := "DL 208/1991", title := "Decreto-Lei n.º 208/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-07", refs := [] }
] }

/-- DL 207/1991: Decreto-Lei n.º 207/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07. -/
def a179948 : Act := { key := "DL 207/1991", title := "Decreto-Lei n.º 207/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 207/1991", art := "8", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 207/1991", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 207/1991", art := "3", sub := "d", ctx := "decreto" }, { act := "DL 207/1991", art := "3", sub := "e", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-07", refs := [{ act := "DL 207/1991", art := "3", sub := "b", ctx := "decreto" }, { act := "DL 207/1991", art := "3", sub := "c", ctx := "decreto" }, { act := "DL 207/1991", art := "3", sub := "d", ctx := "decreto" }, { act := "DL 207/1991", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- DL 205/1991: Decreto-Lei n.º 205/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07. -/
def a179950 : Act := { key := "DL 205/1991", title := "Decreto-Lei n.º 205/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-07", refs := [] }
] }

/-- Lei 14/1991: Lei n.º 14/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07. -/
def a179951 : Act := { key := "Lei 14/1991", title := "Lei n.º 14/91 - Diário da República n.º 130/1991, Série I-A de 1991-06-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-07", refs := [] }
] }

/-- Lei 17/1991: Lei n.º 17/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08. -/
def a179953 : Act := { key := "Lei 17/1991", title := "Lei n.º 17/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-06-08", refs := [] }
] }

/-- Lei 16/1991: Lei n.º 16/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08. -/
def a179954 : Act := { key := "Lei 16/1991", title := "Lei n.º 16/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-06-08", refs := [] }
] }

/-- Lei 15/1991: Lei n.º 15/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08. -/
def a179955 : Act := { key := "Lei 15/1991", title := "Lei n.º 15/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-06-08", refs := [] }
] }

/-- DLR 13/1991/M: DECRETO LEGISLATIVO REGIONAL n.º 13/91/M - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº 131, de 08.06.1991, Pág. 3111 -/
def a179956 : Act := { key := "DLR 13/1991/M", title := "DECRETO LEGISLATIVO REGIONAL n.º 13/91/M - DIARIO DA REPUBLICA - 1.ª SERIE A, Nº 131, de 08.06.1991, Pág. 3111", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-06-08", refs := [] }
] }

/-- DL 209/1991: Decreto-Lei n.º 209/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08. -/
def a179957 : Act := { key := "DL 209/1991", title := "Decreto-Lei n.º 209/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1991-06-08", refs := [] }
] }

/-- DLR 13/1991: Decreto Legislativo Regional n.º 13/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08. -/
def a179958 : Act := { key := "DLR 13/1991", title := "Decreto Legislativo Regional n.º 13/91 - Diário da República n.º 131/1991, Série I-A de 1991-06-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-06-08", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-06-08", refs := [] }
] }

/-- Lei 18/1991: Lei n.º 18/91 - Diário da República n.º 133/1991, Série I-A de 1991-06-12. -/
def a179975 : Act := { key := "Lei 18/1991", title := "Lei n.º 18/91 - Diário da República n.º 133/1991, Série I-A de 1991-06-12.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-06-12", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1991-06-12", refs := [{ act := "Lei 18/1991", art := "51", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1991-06-12", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1991-06-12", refs := [{ act := "Lei 18/1991", art := "39", sub := "n2/i", ctx := "decreto" }, { act := "Lei 18/1991", art := "39", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1991-06-12", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1991-06-12", refs := [{ act := "Lei 18/1991", art := "84", sub := "", ctx := "decreto" }, { act := "DL 211/1979", art := "20", sub := "n1/b", ctx := "" }, { act := "Lei 18/1991", art := "51", sub := "n2/d", ctx := "decreto" }, { act := "Lei 87/1989", art := "9", sub := "n1/c", ctx := "" }] }
] }

/-- DL 210/1991: Decreto-Lei n.º 210/91 - Diário da República n.º 133/1991, Série I-A de 1991-06-12. -/
def a179976 : Act := { key := "DL 210/1991", title := "Decreto-Lei n.º 210/91 - Diário da República n.º 133/1991, Série I-A de 1991-06-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-06-12", refs := [] }
] }

/-- DL 211/1991: Decreto-Lei n.º 211/91 - Diário da República n.º 134/1991, Série I-A de 1991-06-14. -/
def a179977 : Act := { key := "DL 211/1991", title := "Decreto-Lei n.º 211/91 - Diário da República n.º 134/1991, Série I-A de 1991-06-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-06-14", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-06-14", refs := [] }
] }

/-- DRR 17/1991/A: Decreto Regulamentar Regional n.º 17/91/A - Diário da República n.º 135/1991, Série I-B de 1991-06-15. -/
def a179989 : Act := { key := "DRR 17/1991/A", title := "Decreto Regulamentar Regional n.º 17/91/A - Diário da República n.º 135/1991, Série I-B de 1991-06-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-15", refs := [{ act := "DL 794/1976", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-15", refs := [] }
] }

/-- DL 213/1991: Decreto-Lei n.º 213/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a179994 : Act := { key := "DL 213/1991", title := "Decreto-Lei n.º 213/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-17", refs := [{ act := "DL 213/1991", art := "6", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-17", refs := [] }
] }

/-- DL 221/1991: Decreto-Lei n.º 221/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a179995 : Act := { key := "DL 221/1991", title := "Decreto-Lei n.º 221/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-06-17", refs := [] }
] }

/-- DL 212/1991: Decreto-Lei n.º 212/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a179996 : Act := { key := "DL 212/1991", title := "Decreto-Lei n.º 212/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-06-17", refs := [] }
] }

/-- DL 214/1991: Decreto-Lei n.º 214/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a179997 : Act := { key := "DL 214/1991", title := "Decreto-Lei n.º 214/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-06-17", refs := [] }
] }

/-- DL 215/1991: Decreto-Lei n.º 215/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a179998 : Act := { key := "DL 215/1991", title := "Decreto-Lei n.º 215/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-06-17", refs := [] }
] }

/-- DL 216/1991: Decreto-Lei n.º 216/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a179999 : Act := { key := "DL 216/1991", title := "Decreto-Lei n.º 216/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-17", refs := [] }
] }

/-- DL 217/1991: Decreto-Lei n.º 217/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a180000 : Act := { key := "DL 217/1991", title := "Decreto-Lei n.º 217/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-06-17", refs := [] }
] }

/-- DL 218/1991: Decreto-Lei n.º 218/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a180001 : Act := { key := "DL 218/1991", title := "Decreto-Lei n.º 218/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-06-17", refs := [] }
] }

/-- DL 219/1991: Decreto-Lei n.º 219/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a180002 : Act := { key := "DL 219/1991", title := "Decreto-Lei n.º 219/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-06-17", refs := [] }
] }

/-- DL 220/1991: Decreto-Lei n.º 220/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a180003 : Act := { key := "DL 220/1991", title := "Decreto-Lei n.º 220/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-06-17", refs := [] }
] }

/-- DL 222/1991: Decreto-Lei n.º 222/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17. -/
def a180004 : Act := { key := "DL 222/1991", title := "Decreto-Lei n.º 222/91 - Diário da República n.º 136/1991, Série I-A de 1991-06-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-06-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-06-17", refs := [] }
] }

end PtLaw.Acts