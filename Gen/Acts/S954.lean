import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DR 4/2022: Decreto Regulamentar n.º 4/2022 - Diário da República n.º 190/2022, Série I de 2022-09-30 -/
def a268685 : Act := { key := "DR 4/2022", title := "Decreto Regulamentar n.º 4/2022 - Diário da República n.º 190/2022, Série I de 2022-09-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "6", sub := "n6", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DL 44/2002", art := "13", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "13", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "38", sub := "n3", ctx := "" }, { act := "Lei 23/2007", art := "41", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "8-A", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "8-B", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "8-C", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "42", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DL 51/2021", art := "3", sub := "n2", ctx := "" }, { act := "DL 51/2021", art := "3", sub := "n5", ctx := "" }, { act := "DL 51/2021", art := "67", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "60", sub := "n2/c", ctx := "" }, { act := "Lei 23/2007", art := "61", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "12-A", sub := "n2", ctx := "anexo" }, { act := "DR 4/2022", art := "12-A", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "12", sub := "n1/f", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "10", sub := "n2", ctx := "anexo" }, { act := "DR 4/2022", art := "39", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "53", sub := "n1/a", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n1/b", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n6", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "51", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "51", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "17-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "56-A", sub := "n1/e", ctx := "" }, { act := "Lei 23/2007", art := "56-A", sub := "n1/f", ctx := "" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/a", ctx := "" }, { act := "Lei 23/2007", art := "54", sub := "n1/g", ctx := "" }] },
    { ctx := "anexo", label := "18-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/g", ctx := "" }, { act := "Lei 23/2007", art := "54", sub := "n1/h", ctx := "" }, { act := "Portaria 1563/2007", art := "2", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "99", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "100", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "18-B", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/i", ctx := "" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "55", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "19-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/e", ctx := "" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/f", ctx := "" }, { act := "Lei 23/2007", art := "62", sub := "n6/c", ctx := "" }] },
    { ctx := "anexo", label := "23-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "17-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "23-B", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/k", ctx := "" }] },
    { ctx := "anexo", label := "23-C", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "57-A", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "62", sub := "n8", ctx := "" }, { act := "Lei 23/2007", art := "59", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "24-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "12", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "24-B", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "58", sub := "n5", ctx := "" }, { act := "Portaria 1563/2007", art := "2", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "99", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "100", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "65", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "59", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "31-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "61-B", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "88", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "89", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "61", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "32-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "61-A", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "62", sub := "", ctx := "" }, { act := "DL 51/2021", art := "3", sub := "n2", ctx := "" }, { act := "DL 51/2021", art := "3", sub := "n5", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n8", ctx := "" }] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "53", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n3", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n5", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "13", sub := "n1/c", ctx := "anexo" }] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "53", sub := "n3", ctx := "" }, { act := "Lei 23/2007", art := "53", sub := "n8", ctx := "" }, { act := "Lei 23/2007", art := "52-A", sub := "n1/a", ctx := "" }, { act := "Lei 23/2007", art := "12", sub := "n6", ctx := "" }] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "14", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "71", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "67", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "68", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "212", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "54", sub := "n1/a", ctx := "" }, { act := "Lei 23/2007", art := "54", sub := "n1/g", ctx := "" }] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "56", sub := "n4", ctx := "" }, { act := "Lei 23/2007", art := "71", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "71-A", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "71", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "72", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "42", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "18-B", sub := "n1/b", ctx := "anexo" }, { act := "Lei 23/2007", art := "212", sub := "n9", ctx := "" }, { act := "Lei 23/2007", art := "62", sub := "n5/c", ctx := "" }, { act := "Lei 23/2007", art := "72", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "49-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "57-A", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "212", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "51-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "12", sub := "n1/a", ctx := "anexo" }, { act := "DR 4/2022", art := "12", sub := "n1/d", ctx := "anexo" }, { act := "Lei 23/2007", art := "87-A", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "212", sub := "n9", ctx := "" }, { act := "Lei 23/2007", art := "77", sub := "n3", ctx := "" }, { act := "Lei 23/2007", art := "77", sub := "n4", ctx := "" }, { act := "Lei 23/2007", art := "77", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "88", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "88", sub := "n2/a", ctx := "" }, { act := "Lei 23/2007", art := "89", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "89", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "89", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "88", sub := "n5", ctx := "" }, { act := "Lei 23/2007", art := "89", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "90", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "121-B", sub := "", ctx := "" }, { act := "DR 4/2022", art := "51", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "91", sub := "n5", ctx := "" }, { act := "Lei 23/2007", art := "62", sub := "n7", ctx := "" }, { act := "Lei 23/2007", art := "62", sub := "n8/a", ctx := "" }, { act := "Lei 23/2007", art := "91-B", sub := "n3", ctx := "" }, { act := "Lei 23/2007", art := "91-B", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "58", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "58-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "91-A", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "91-A", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "58-B", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "91-C", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "91-A", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "59", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "111", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "109", sub := "n2/a", ctx := "" }, { act := "Lei 23/2007", art := "109", sub := "n2/c", ctx := "" }, { act := "Lei 23/2007", art := "112", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "60", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "116", sub := "n1/d", ctx := "" }] },
    { ctx := "anexo", label := "61", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "122", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/b", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/c", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/d", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/j", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/a", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/e", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/f", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/g", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/h", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/i", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/k", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/l", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/m", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/n", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/o", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/p", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/q", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/r", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n4", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n8", ctx := "" }] },
    { ctx := "anexo", label := "62", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "123", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "123", sub := "n1/b", ctx := "" }] },
    { ctx := "anexo", label := "62-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "123-A", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "62-B", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "124-B", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "124-B", sub := "n1/b", ctx := "" }, { act := "Lei 23/2007", art := "124-B", sub := "n1/c", ctx := "" }, { act := "Lei 23/2007", art := "124-B", sub := "n1/e", ctx := "" }, { act := "Lei 23/2007", art := "124-B", sub := "n1/h", ctx := "" }, { act := "Lei 23/2007", art := "124-B", sub := "n1/i", ctx := "" }, { act := "Lei 23/2007", art := "124-E", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "63", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "52", sub := "n1/d", ctx := "" }, { act := "Lei 23/2007", art := "212", sub := "n9", ctx := "" }, { act := "Lei 23/2007", art := "78", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "121-E", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "122", sub := "n1/p", ctx := "" }, { act := "DR 4/2022", art := "61", sub := "n18", ctx := "" }] },
    { ctx := "anexo", label := "64", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "212", sub := "n9", ctx := "" }] },
    { ctx := "anexo", label := "65", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "63", sub := "n12", ctx := "anexo" }, { act := "DR 4/2022", art := "63", sub := "n13", ctx := "anexo" }] },
    { ctx := "anexo", label := "65-A", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "3", sub := "n1/d", ctx := "" }, { act := "Lei 23/2007", art := "77", sub := "n1/b", ctx := "" }] },
    { ctx := "anexo", label := "65-B", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "65-C", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "90-A", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "65-D", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "3", sub := "d", ctx := "" }, { act := "DL 486/1999", art := "78", sub := "n1", ctx := "" }, { act := "DL 486/1999", art := "78", sub := "n2", ctx := "" }, { act := "DL 486/1999", art := "99", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "65-E", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "90-A", sub := "", ctx := "" }, { act := "DL 486/1999", art := "78", sub := "n1", ctx := "" }, { act := "DL 486/1999", art := "78", sub := "n2", ctx := "" }, { act := "DL 486/1999", art := "99", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "3", sub := "d", ctx := "" }] },
    { ctx := "anexo", label := "65-F", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "65-G", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "65-H", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "65-I", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "65-J", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "65-K", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "80", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "85", sub := "n3", ctx := "" }, { act := "Lei 23/2007", art := "85", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "66", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "121-A", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "67", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 7/2001", art := "2-A", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "104", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "99", sub := "n1/b", ctx := "" }, { act := "Lei 23/2007", art := "99", sub := "n1/f", ctx := "" }] },
    { ctx := "anexo", label := "68", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "98", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "121-A", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "69", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "108", sub := "n7", ctx := "" }, { act := "Lei 23/2007", art := "121-A", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "70", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "71", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "72", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "73", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "78", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "121-E", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "212", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "74", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "121-J", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "126", sub := "n6", ctx := "" }, { act := "Lei 23/2007", art := "126", sub := "n5", ctx := "" }, { act := "Lei 23/2007", art := "212", sub := "n9", ctx := "" }, { act := "Lei 23/2007", art := "121-J", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "130", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "75", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "212", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "76", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "131", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "121-I", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "77", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "131", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "78", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "116", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "118", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "121-I", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "79", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DL 78/1987", art := "250", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "146", sub := "n7", ctx := "" }, { act := "Lei 23/2007", art := "146", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "80", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "139", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "81", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "136", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "136", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "82", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "160", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "160", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "33-A", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "151", sub := "n4", ctx := "" }, { act := "Lei 23/2007", art := "151", sub := "n5", ctx := "" }] },
    { ctx := "anexo", label := "83", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "169", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "146", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "171", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "152", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "158", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "84", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "149", sub := "n2", ctx := "" }, { act := "Lei 23/2007", art := "149", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "85", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "169", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "172", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "86", status := .inForce, vigor := "2022-09-30", refs := [{ act := "DR 4/2022", art := "83", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "87", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "88", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "89", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "90", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "91", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "80", sub := "n1/a", ctx := "" }, { act := "DL 244/1998", art := "38", sub := "a", ctx := "" }, { act := "DL 244/1998", art := "38", sub := "b", ctx := "" }, { act := "DR 4/2022", art := "67", sub := "", ctx := "" }, { act := "DL 244/1998", art := "38", sub := "c", ctx := "" }, { act := "DL 244/1998", art := "36", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "78", sub := "", ctx := "" }, { act := "DR 4/2022", art := "63", sub := "", ctx := "" }, { act := "DL 244/1998", art := "35", sub := "a", ctx := "" }, { act := "DL 244/1998", art := "35", sub := "b", ctx := "" }, { act := "DR 4/2022", art := "95", sub := "", ctx := "" }, { act := "DL 244/1998", art := "35", sub := "c", ctx := "" }, { act := "DL 244/1998", art := "35", sub := "d", ctx := "" }, { act := "DR 4/2022", art := "93", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "80", sub := "", ctx := "" }, { act := "DR 4/2022", art := "64", sub := "", ctx := "" }, { act := "DR 4/2022", art := "74", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "217", sub := "n8", ctx := "" }, { act := "Lei 23/2007", art := "212", sub := "n1", ctx := "" }, { act := "Lei 23/2007", art := "59", sub := "", ctx := "" }, { act := "DR 4/2022", art := "20", sub := "", ctx := "" }, { act := "DR 4/2022", art := "27", sub := "", ctx := "" }, { act := "DR 4/2022", art := "29", sub := "", ctx := "" }, { act := "DR 4/2022", art := "30", sub := "", ctx := "" }, { act := "DR 6/2004", art := "71", sub := "", ctx := "" }, { act := "Lei 23/2007", art := "217", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "92", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "59", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "92-A", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "92-B", status := .inForce, vigor := "2022-09-30", refs := [{ act := "Lei 23/2007", art := "124", sub := "n5", ctx := "" }, { act := "Lei 23/2007", art := "215", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "92-C", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "anexo", label := "93", status := .inForce, vigor := "2022-09-30", refs := [] }
] }

/-- Portaria 249-A/2022: Portaria n.º 249-A/2022 - Diário da República n.º 190/2022, 2º Suplemento, Série I de 2022-09-30 -/
def a268688 : Act := { key := "Portaria 249-A/2022", title := "Portaria n.º 249-A/2022 - Diário da República n.º 190/2022, 2º Suplemento, Série I de 2022-09-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-09-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-09-30", refs := [] }
] }

/-- Portaria 249-B/2022: Portaria n.º 249-B/2022 - Diário da República n.º 190/2022, 2º Suplemento, Série I de 2022-09-30 -/
def a268689 : Act := { key := "Portaria 249-B/2022", title := "Portaria n.º 249-B/2022 - Diário da República n.º 190/2022, 2º Suplemento, Série I de 2022-09-30", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2022-09-30", refs := [] }
] }

/-- DRR 19/2022/A: Decreto Regulamentar Regional n.º 19/2022/A - Diário da República n.º 191/2022, Série I de 2022-10-03 -/
def a268692 : Act := { key := "DRR 19/2022/A", title := "Decreto Regulamentar Regional n.º 19/2022/A - Diário da República n.º 191/2022, Série I de 2022-10-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2022-10-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2022-10-03", refs := [] }
] }

/-- Portaria 249-C/2022: Portaria n.º 249-C/2022 - Diário da República n.º 191/2022, 1º Suplemento, Série I de 2022-10-03 -/
def a268693 : Act := { key := "Portaria 249-C/2022", title := "Portaria n.º 249-C/2022 - Diário da República n.º 191/2022, 1º Suplemento, Série I de 2022-10-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-03", refs := [{ act := "Portaria 160-B/2022", art := "2", sub := "", ctx := "" }, { act := "Portaria 160-B/2022", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-03", refs := [{ act := "Portaria 164-A/2022", art := "2", sub := "", ctx := "" }, { act := "Portaria 160-B/2022", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-03", refs := [{ act := "Portaria 160-B/2022", art := "2", sub := "", ctx := "" }, { act := "Portaria 160-B/2022", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-03", refs := [] }
] }

/-- DL 67/2022: Decreto-Lei n.º 67/2022 - Diário da República n.º 192/2022, Série I de 2022-10-04 -/
def a268694 : Act := { key := "DL 67/2022", title := "Decreto-Lei n.º 67/2022 - Diário da República n.º 192/2022, Série I de 2022-10-04", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-04", refs := [{ act := "Lei 12/2022", art := "297", sub := "n7", ctx := "" }, { act := "Lei 12/2022", art := "297", sub := "n9", ctx := "" }, { act := "DL 43-A/2022", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-04", refs := [{ act := "Lei 12/2022", art := "297", sub := "n7", ctx := "" }, { act := "Lei 12/2022", art := "297", sub := "n9", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-04", refs := [{ act := "DL 43-A/2022", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-04", refs := [] }
] }

/-- Portaria 250/2022: Portaria n.º 250/2022 - Diário da República n.º 192/2022, Série I de 2022-10-04 -/
def a268695 : Act := { key := "Portaria 250/2022", title := "Portaria n.º 250/2022 - Diário da República n.º 192/2022, Série I de 2022-10-04", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2022-10-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-10-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2022-10-04", refs := [] }
] }

/-- Portaria 251/2022: Portaria n.º 251/2022 - Diário da República n.º 193/2022, Série I de 2022-10-06 -/
def a268699 : Act := { key := "Portaria 251/2022", title := "Portaria n.º 251/2022 - Diário da República n.º 193/2022, Série I de 2022-10-06", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-06", refs := [] }
] }

/-- Portaria 252/2022: Portaria n.º 252/2022 - Diário da República n.º 193/2022, Série I de 2022-10-06 -/
def a268700 : Act := { key := "Portaria 252/2022", title := "Portaria n.º 252/2022 - Diário da República n.º 193/2022, Série I de 2022-10-06", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-06", refs := [{ act := "Portaria 170/2022", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-06", refs := [] }
] }

/-- DLR 23/2022/A: Decreto Legislativo Regional n.º 23/2022/A - Diário da República n.º 194/2022, Série I de 2022-10-07 -/
def a268714 : Act := { key := "DLR 23/2022/A", title := "Decreto Legislativo Regional n.º 23/2022/A - Diário da República n.º 194/2022, Série I de 2022-10-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-07", refs := [{ act := "Lei 12-A/2008", art := "113", sub := "n2/b", ctx := "" }, { act := "Lei 35/2014", art := "42", sub := "n1/c", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-07", refs := [{ act := "Lei 114/2017", art := "18", sub := "", ctx := "" }, { act := "Lei 71/2018", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-07", refs := [{ act := "Lei 114/2017", art := "18", sub := "n8", ctx := "" }, { act := "Lei 71/2018", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-10-07", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-10-07", refs := [{ act := "DLR 23/2022/A", art := "3", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-10-07", refs := [] }
] }

/-- Decreto 5/2022: Decreto n.º 5/2022 - Diário da República n.º 195/2022, Série I de 2022-10-10 -/
def a268715 : Act := { key := "Decreto 5/2022", title := "Decreto n.º 5/2022 - Diário da República n.º 195/2022, Série I de 2022-10-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-10", refs := [{ act := "Decreto 30/2017", art := "2", sub := "", ctx := "" }, { act := "Decreto 30/2017", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-10", refs := [{ act := "Decreto 5/2022", art := "2", sub := "n1", ctx := "decreto" }, { act := "Decreto 5/2022", art := "2", sub := "n2", ctx := "decreto" }, { act := "Decreto 5/2022", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-10", refs := [] }
] }

/-- DR 5/2022: Decreto Regulamentar n.º 5/2022 - Diário da República n.º 196/2022, Série I de 2022-10-11 -/
def a268718 : Act := { key := "DR 5/2022", title := "Decreto Regulamentar n.º 5/2022 - Diário da República n.º 196/2022, Série I de 2022-10-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-11", refs := [{ act := "Lei 12/2022", art := "89", sub := "n8", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-10-11", refs := [{ act := "DR 5/2022", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-10-11", refs := [] }
] }

/-- DL 68/2022: Decreto-Lei n.º 68/2022 - Diário da República n.º 197/2022, Série I de 2022-10-12 -/
def a268719 : Act := { key := "DL 68/2022", title := "Decreto-Lei n.º 68/2022 - Diário da República n.º 197/2022, Série I de 2022-10-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-12", refs := [{ act := "DL 144/2017", art := "18", sub := "n2/d", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-12", refs := [{ act := "DL 144/2017", art := "18", sub := "n2/d", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-12", refs := [] }
] }

/-- DL 69/2022: Decreto-Lei n.º 69/2022 - Diário da República n.º 197/2022, Série I de 2022-10-12 -/
def a268720 : Act := { key := "DL 69/2022", title := "Decreto-Lei n.º 69/2022 - Diário da República n.º 197/2022, Série I de 2022-10-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-12", refs := [] }
] }

/-- DL 71/2022: Decreto-Lei n.º 71/2022 - Diário da República n.º 199/2022, Série I de 2022-10-14 -/
def a268725 : Act := { key := "DL 71/2022", title := "Decreto-Lei n.º 71/2022 - Diário da República n.º 199/2022, Série I de 2022-10-14", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-14", refs := [{ act := "DL 68-A/2015", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-14", refs := [] }
] }

/-- Portaria 252-A/2022: Portaria n.º 252-A/2022 - Diário da República n.º 200/2022, 1º Suplemento, Série I de 2022-10-17 -/
def a268730 : Act := { key := "Portaria 252-A/2022", title := "Portaria n.º 252-A/2022 - Diário da República n.º 200/2022, 1º Suplemento, Série I de 2022-10-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-17", refs := [{ act := "DL 293/2003", art := "11", sub := "n2", ctx := "" }, { act := "DL 293/2003", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-17", refs := [] }
] }

/-- DL 72/2022: Decreto-Lei n.º 72/2022 - Diário da República n.º 202/2022, Série I de 2022-10-19 -/
def a268734 : Act := { key := "DL 72/2022", title := "Decreto-Lei n.º 72/2022 - Diário da República n.º 202/2022, Série I de 2022-10-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-19", refs := [{ act := "DL 15/2022", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-19", refs := [{ act := "DL 15/2022", art := "32", sub := "n6", ctx := "" }, { act := "DL 15/2022", art := "32", sub := "n9", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-19", refs := [] }
] }

/-- Portaria 253/2022: Portaria n.º 253/2022 - Diário da República n.º 203/2022, Série I de 2022-10-20 -/
def a268735 : Act := { key := "Portaria 253/2022", title := "Portaria n.º 253/2022 - Diário da República n.º 203/2022, Série I de 2022-10-20", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2022-10-20", refs := [{ act := "Lei 2/2014", art := "47", sub := "", ctx := "" }] }
] }

/-- DLR 24/2022/A: Decreto Legislativo Regional n.º 24/2022/A - Diário da República n.º 203/2022, Série I de 2022-10-20 -/
def a268736 : Act := { key := "DLR 24/2022/A", title := "Decreto Legislativo Regional n.º 24/2022/A - Diário da República n.º 203/2022, Série I de 2022-10-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2022-10-20", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2022-10-20", refs := [] }
] }

/-- DL 73/2022: Decreto-Lei n.º 73/2022 - Diário da República n.º 205/2022, Série I de 2022-10-24 -/
def a268739 : Act := { key := "DL 73/2022", title := "Decreto-Lei n.º 73/2022 - Diário da República n.º 205/2022, Série I de 2022-10-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 28-A/2020", art := "2", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "2-A", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 73/2022", art := "1", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 73/2022", art := "1", sub := "n2", ctx := "anexo" }, { act := "DL 73/2022", art := "6", sub := "n1/a", ctx := "anexo" }, { act := "DL 73/2022", art := "5", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "3-A", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 73/2022", art := "2-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 23/2010", art := "20", sub := "", ctx := "" }, { act := "DL 73/2022", art := "6-B", sub := "", ctx := "anexo" }, { act := "DL 73/2022", art := "3-A", sub := "", ctx := "anexo" }, { act := "DL 73/2022", art := "3", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 23/2010", art := "4-A", sub := "n1/b/i", ctx := "" }, { act := "DL 23/2010", art := "4-A", sub := "n1/b/ii", ctx := "" }, { act := "DL 73/2022", art := "7", sub := "n2", ctx := "anexo" }, { act := "DL 73/2022", art := "7", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "6-A", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 15/2022", art := "142", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6-B", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-10-24", refs := [] }
] }

/-- DL 74/2022: Decreto-Lei n.º 74/2022 - Diário da República n.º 205/2022, Série I de 2022-10-24 -/
def a268740 : Act := { key := "DL 74/2022", title := "Decreto-Lei n.º 74/2022 - Diário da República n.º 205/2022, Série I de 2022-10-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 175/2012", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-10-24", refs := [{ act := "Portaria 311-D/2011", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "2", sub := "n1", ctx := "anexo" }, { act := "DL 70/2010", art := "2", sub := "n4", ctx := "" }, { act := "DL 70/2010", art := "2", sub := "n5", ctx := "" }, { act := "DL 74/2022", art := "15-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2022-10-24", refs := [{ act := "Lei 81/2014", art := "14", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "10", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "15", sub := "n1/b", ctx := "anexo" }, { act := "DL 74/2022", art := "15", sub := "n1/c", ctx := "anexo" }, { act := "DL 18/2008", art := "5", sub := "n4/c", ctx := "" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "15-A", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "24", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "14", sub := "n1", ctx := "anexo" }, { act := "DL 74/2022", art := "15", sub := "n1/a", ctx := "anexo" }, { act := "DL 74/2022", art := "15", sub := "n3", ctx := "anexo" }, { act := "DL 74/2022", art := "15-A", sub := "", ctx := "anexo" }, { act := "DL 74/2022", art := "17", sub := "n1/c", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "15", sub := "n3/a", ctx := "anexo" }, { act := "DL 74/2022", art := "15", sub := "n3/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "20-A", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 175/2012", art := "21", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "16", sub := "n11", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "15", sub := "n3/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 70/2010", art := "4", sub := "n8", ctx := "" }, { act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2022-10-24", refs := [{ act := "Lei 23/2007", art := "82", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2022-10-24", refs := [{ act := "Portaria 311-D/2011", art := "3", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2022-10-24", refs := [{ act := "Portaria 311-D/2011", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "5", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "36", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "36", sub := "", ctx := "anexo2" }, { act := "DL 157/2006", art := "17", sub := "", ctx := "" }, { act := "DL 157/2006", art := "20", sub := "n3", ctx := "" }] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "27", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "27", sub := "g", ctx := "anexo2" }, { act := "DL 74/2022", art := "18", sub := "n4", ctx := "anexo2" }, { act := "DL 74/2022", art := "11", sub := "n2/c", ctx := "anexo2" }, { act := "DL 29-B/2021", art := "9", sub := "", ctx := "" }, { act := "DL 53-B/2021", art := "16", sub := "", ctx := "" }, { act := "DL 53-B/2021", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "10", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "4", sub := "l", ctx := "anexo2" }, { act := "DL 74/2022", art := "4", sub := "o", ctx := "anexo2" }, { act := "DL 74/2022", art := "4", sub := "q", ctx := "anexo2" }, { act := "Lei 81/2014", art := "14", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "18", sub := "n2", ctx := "anexo2" }, { act := "DL 74/2022", art := "18", sub := "n3", ctx := "anexo2" }, { act := "DL 150-A/1991", art := "2", sub := "", ctx := "" }, { act := "DL 150-A/1991", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "60", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "61", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "12", sub := "n7", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "b", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "27", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "3", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "34", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "34", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "3", sub := "a", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "35", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "15", sub := "n1", ctx := "anexo2" }, { act := "DL 74/2022", art := "16", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "36", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "37", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "38", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "b", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "39", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "40", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "41", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "b", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "72", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "14", sub := "n1/e", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "42", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "43", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "14", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "44", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "20", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "45", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "46", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "47", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "14", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "48", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "20", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "49", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }, { act := "DL 74/2022", art := "10", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "11", sub := "n3/a", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "n4", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "n5", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "50", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "51", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "14", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "52", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "20", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "53", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "54", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "55", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "56", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "54", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "57", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "58", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "59", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }, { act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "63", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "60", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "61", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "62", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "59", sub := "n2/c", ctx := "anexo2" }, { act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "b", ctx := "anexo2" }, { act := "DL 74/2022", art := "10", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "30", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "63", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "7", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "13", sub := "n3", ctx := "anexo2" }, { act := "DL 74/2022", art := "59", sub := "n6", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "64", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "65", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "", ctx := "anexo2" }, { act := "DL 384/1987", art := "17", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "66", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "67", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "68", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "69", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "65", sub := "n3", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "70", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "71", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "20", sub := "", ctx := "anexo2" }, { act := "DL 150-A/1991", art := "2", sub := "", ctx := "" }, { act := "DL 150-A/1991", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "72", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "26", sub := "a", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "c", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "73", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "d", ctx := "anexo2" }, { act := "DL 74/2022", art := "26", sub := "e", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "74", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "14", sub := "n1/d", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "75", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "76", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "21", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "25", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "22", sub := "n3", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "77", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 175/2012", art := "21", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "78", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "79", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "80", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "54", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "11", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "12", sub := "", ctx := "anexo2" }, { act := "DL 74/2022", art := "31", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "81", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 18/2008", art := "5", sub := "n4/c", ctx := "" }] },
    { ctx := "anexo2", label := "82", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "85", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "83", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "19", sub := "n5", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "84", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 74/2022", art := "63", sub := "n4", ctx := "anexo2" }, { act := "DL 74/2022", art := "18", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "85", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "86", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "anexo2", label := "87", status := .inForce, vigor := "2022-10-24", refs := [] }
] }

/-- Portaria 254/2022: Portaria n.º 254/2022 - Diário da República n.º 205/2022, Série I de 2022-10-24 -/
def a268743 : Act := { key := "Portaria 254/2022", title := "Portaria n.º 254/2022 - Diário da República n.º 205/2022, Série I de 2022-10-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-24", refs := [{ act := "DL 145/2009", art := "67", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-24", refs := [] }
] }

/-- Portaria 255/2022: Portaria n.º 255/2022 - Diário da República n.º 207/2022, Série I de 2022-10-26 -/
def a268749 : Act := { key := "Portaria 255/2022", title := "Portaria n.º 255/2022 - Diário da República n.º 207/2022, Série I de 2022-10-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-26", refs := [{ act := "DL 73/2020", art := "2", sub := "n1", ctx := "" }, { act := "DL 40/2017", art := "28", sub := "n2", ctx := "" }, { act := "DL 73/2020", art := "2", sub := "n1/c", ctx := "" }, { act := "DL 73/2020", art := "2", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-26", refs := [] }
] }

/-- Portaria 256/2022: Portaria n.º 256/2022 - Diário da República n.º 208/2022, Série I de 2022-10-27 -/
def a268752 : Act := { key := "Portaria 256/2022", title := "Portaria n.º 256/2022 - Diário da República n.º 208/2022, Série I de 2022-10-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-27", refs := [] }
] }

/-- Portaria 257/2022: Portaria n.º 257/2022 - Diário da República n.º 208/2022, Série I de 2022-10-27 -/
def a268753 : Act := { key := "Portaria 257/2022", title := "Portaria n.º 257/2022 - Diário da República n.º 208/2022, Série I de 2022-10-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-27", refs := [] }
] }

/-- Portaria 258/2022: Portaria n.º 258/2022 - Diário da República n.º 208/2022, Série I de 2022-10-27 -/
def a268754 : Act := { key := "Portaria 258/2022", title := "Portaria n.º 258/2022 - Diário da República n.º 208/2022, Série I de 2022-10-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-27", refs := [] }
] }

/-- Portaria 261/2022: Portaria n.º 261/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28 -/
def a268763 : Act := { key := "Portaria 261/2022", title := "Portaria n.º 261/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-28", refs := [{ act := "Lei 7/2009", art := "275", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-28", refs := [] }
] }

/-- Portaria 262/2022: Portaria n.º 262/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28 -/
def a268764 : Act := { key := "Portaria 262/2022", title := "Portaria n.º 262/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-28", refs := [] }
] }

/-- Portaria 263/2022: Portaria n.º 263/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28 -/
def a268765 : Act := { key := "Portaria 263/2022", title := "Portaria n.º 263/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-28", refs := [] }
] }

/-- Portaria 264/2022: Portaria n.º 264/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28 -/
def a268766 : Act := { key := "Portaria 264/2022", title := "Portaria n.º 264/2022 - Diário da República n.º 209/2022, Série I de 2022-10-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-28", refs := [] }
] }

/-- DL 75/2022: Decreto-Lei n.º 75/2022 - Diário da República n.º 210/2022, Série I de 2022-10-31 -/
def a268769 : Act := { key := "DL 75/2022", title := "Decreto-Lei n.º 75/2022 - Diário da República n.º 210/2022, Série I de 2022-10-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-31", refs := [{ act := "DL 75/2022", art := "3", sub := "", ctx := "" }, { act := "DL 75/2022", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 75/2022", art := "6", sub := "n6", ctx := "decreto" }, { act := "DL 75/2022", art := "7", sub := "", ctx := "" }, { act := "DL 75/2022", art := "4", sub := "", ctx := "" }, { act := "DL 75/2022", art := "13", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-10-31", refs := [{ act := "DL 4/2015", art := "108", sub := "", ctx := "" }, { act := "DL 75/2022", art := "3", sub := "", ctx := "decreto" }, { act := "DL 75/2022", art := "4", sub := "", ctx := "decreto" }, { act := "DL 75/2022", art := "9", sub := "n1", ctx := "decreto" }, { act := "Lei 37/2014", art := "4-A", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-10-31", refs := [{ act := "DL 75/2022", art := "3", sub := "", ctx := "decreto" }, { act := "DL 75/2022", art := "4", sub := "", ctx := "decreto" }, { act := "DL 75/2022", art := "3", sub := "n2", ctx := "decreto" }, { act := "DL 75/2022", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-10-31", refs := [{ act := "DL 75/2022", art := "3", sub := "n3", ctx := "decreto" }, { act := "DL 75/2022", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2022-10-31", refs := [{ act := "DL 75/2022", art := "10", sub := "", ctx := "decreto" }, { act := "DL 75/2022", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2022-10-31", refs := [] }
] }

/-- DL 76/2022: Decreto-Lei n.º 76/2022 - Diário da República n.º 210/2022, Série I de 2022-10-31 -/
def a268770 : Act := { key := "DL 76/2022", title := "Decreto-Lei n.º 76/2022 - Diário da República n.º 210/2022, Série I de 2022-10-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-10-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-10-31", refs := [] }
] }

/-- Portaria 265/2022: Portaria n.º 265/2022 - Diário da República n.º 211/2022, Série I de 2022-11-02 -/
def a268773 : Act := { key := "Portaria 265/2022", title := "Portaria n.º 265/2022 - Diário da República n.º 211/2022, Série I de 2022-11-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-02", refs := [] }
] }

/-- Portaria 266/2022: Portaria n.º 266/2022 - Diário da República n.º 211/2022, Série I de 2022-11-02 -/
def a268774 : Act := { key := "Portaria 266/2022", title := "Portaria n.º 266/2022 - Diário da República n.º 211/2022, Série I de 2022-11-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-02", refs := [] }
] }

/-- Portaria 267/2022: Portaria n.º 267/2022 - Diário da República n.º 212/2022, Série I de 2022-11-03 -/
def a268777 : Act := { key := "Portaria 267/2022", title := "Portaria n.º 267/2022 - Diário da República n.º 212/2022, Série I de 2022-11-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-03", refs := [{ act := "DL 64/2017", art := "2-A", sub := "n1", ctx := "" }, { act := "DL 23/2010", art := "14", sub := "n2/a", ctx := "" }, { act := "DL 23/2010", art := "14", sub := "n2/c", ctx := "" }, { act := "DL 23/2010", art := "14", sub := "n2/d", ctx := "" }, { act := "DL 23/2010", art := "14", sub := "n2/e", ctx := "" }, { act := "DL 23/2010", art := "14", sub := "n2/f", ctx := "" }, { act := "DL 23/2010", art := "14", sub := "n2/g", ctx := "" }, { act := "DL 23/2010", art := "14", sub := "n2/j", ctx := "" }, { act := "DL 64/2017", art := "6-B", sub := "n1", ctx := "" }, { act := "DL 64/2017", art := "6-B", sub := "n3", ctx := "" }, { act := "DL 64/2017", art := "6", sub := "", ctx := "" }, { act := "DL 15/2022", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-03", refs := [{ act := "DL 15/2022", art := "33", sub := "n3/a", ctx := "" }, { act := "DL 15/2022", art := "33", sub := "n3/b", ctx := "" }, { act := "DL 15/2022", art := "33", sub := "n3/c", ctx := "" }, { act := "DL 15/2022", art := "33", sub := "n3/d", ctx := "" }, { act := "DL 15/2022", art := "32", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-03", refs := [{ act := "DL 64/2017", art := "1", sub := "n2/b", ctx := "" }, { act := "DL 64/2017", art := "6", sub := "n1/a", ctx := "" }, { act := "DL 64/2017", art := "3", sub := "n5/b", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-11-03", refs := [] }
] }

/-- Portaria 268/2022: Portaria n.º 268/2022 - Diário da República n.º 212/2022, Série I de 2022-11-03 -/
def a268778 : Act := { key := "Portaria 268/2022", title := "Portaria n.º 268/2022 - Diário da República n.º 212/2022, Série I de 2022-11-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-03", refs := [] }
] }

/-- DRR 21/2022/A: Decreto Regulamentar Regional n.º 21/2022/A - Diário da República n.º 213/2022, Série I de 2022-11-04 -/
def a268779 : Act := { key := "DRR 21/2022/A", title := "Decreto Regulamentar Regional n.º 21/2022/A - Diário da República n.º 213/2022, Série I de 2022-11-04", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-04", refs := [{ act := "DRR 6/2022/A", art := "13", sub := "i", ctx := "" }, { act := "DRR 6/2022/A", art := "17", sub := "n7/c", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-04", refs := [{ act := "DRR 6/2022/A", art := "13", sub := "i", ctx := "" }, { act := "DRR 6/2022/A", art := "17", sub := "n7/c", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-04", refs := [] }
] }

/-- Portaria 268-A/2022: Portaria n.º 268-A/2022 - Diário da República n.º 213/2022, 1º Suplemento, Série I de 2022-11-04 -/
def a268780 : Act := { key := "Portaria 268-A/2022", title := "Portaria n.º 268-A/2022 - Diário da República n.º 213/2022, 1º Suplemento, Série I de 2022-11-04", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-04", refs := [{ act := "Portaria 160-B/2022", art := "2", sub := "", ctx := "" }, { act := "Portaria 160-B/2022", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-04", refs := [{ act := "Portaria 164-A/2022", art := "2", sub := "", ctx := "" }, { act := "Portaria 160-B/2022", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-04", refs := [{ act := "Portaria 160-B/2022", art := "2", sub := "", ctx := "" }, { act := "Portaria 160-B/2022", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-04", refs := [] }
] }

/-- DL 77/2022: Decreto-Lei n.º 77/2022 - Diário da República n.º 214/2022, Série I de 2022-11-07 -/
def a268781 : Act := { key := "DL 77/2022", title := "Decreto-Lei n.º 77/2022 - Diário da República n.º 214/2022, Série I de 2022-11-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-07", refs := [] }
] }

/-- DL 78/2022: Decreto-Lei n.º 78/2022 - Diário da República n.º 214/2022, Série I de 2022-11-07 -/
def a268782 : Act := { key := "DL 78/2022", title := "Decreto-Lei n.º 78/2022 - Diário da República n.º 214/2022, Série I de 2022-11-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-11-07", refs := [{ act := "Lei 30/2021", art := "2-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-11-07", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-11-07", refs := [{ act := "Lei 30/2021", art := "27", sub := "n2", ctx := "" }] }
] }

/-- Portaria 270/2022: Portaria n.º 270/2022 - Diário da República n.º 216/2022, Série I de 2022-11-09 -/
def a268787 : Act := { key := "Portaria 270/2022", title := "Portaria n.º 270/2022 - Diário da República n.º 216/2022, Série I de 2022-11-09", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-09", refs := [] }
] }

/-- Portaria 271/2022: Portaria n.º 271/2022 - Diário da República n.º 216/2022, Série I de 2022-11-09 -/
def a268788 : Act := { key := "Portaria 271/2022", title := "Portaria n.º 271/2022 - Diário da República n.º 216/2022, Série I de 2022-11-09", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-09", refs := [] }
] }

/-- Portaria 272/2022: Portaria n.º 272/2022 - Diário da República n.º 217/2022, Série I de 2022-11-10 -/
def a268789 : Act := { key := "Portaria 272/2022", title := "Portaria n.º 272/2022 - Diário da República n.º 217/2022, Série I de 2022-11-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-10", refs := [{ act := "Portaria 45/2021", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-10", refs := [] }
] }

/-- Portaria 273/2022: Portaria n.º 273/2022 - Diário da República n.º 217/2022, Série I de 2022-11-10 -/
def a268790 : Act := { key := "Portaria 273/2022", title := "Portaria n.º 273/2022 - Diário da República n.º 217/2022, Série I de 2022-11-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-10", refs := [{ act := "Portaria 58/2017", art := "4", sub := "", ctx := "" }, { act := "Portaria 58/2017", art := "13", sub := "", ctx := "" }, { act := "Portaria 273/2022", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-11-10", refs := [{ act := "DL 28/1984", art := "66", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-11-10", refs := [] }
] }

/-- DLR 25/2022/A: Decreto Legislativo Regional n.º 25/2022/A - Diário da República n.º 217/2022, Série I de 2022-11-10 -/
def a268791 : Act := { key := "DLR 25/2022/A", title := "Decreto Legislativo Regional n.º 25/2022/A - Diário da República n.º 217/2022, Série I de 2022-11-10", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2022-11-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2022-11-10", refs := [] }
] }

/-- DRR 22/2022/A: Decreto Regulamentar Regional n.º 22/2022/A - Diário da República n.º 218/2022, Série I de 2022-11-11 -/
def a268793 : Act := { key := "DRR 22/2022/A", title := "Decreto Regulamentar Regional n.º 22/2022/A - Diário da República n.º 218/2022, Série I de 2022-11-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-11-11", refs := [{ act := "DRR 22/2022/A", art := "3", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-11-11", refs := [{ act := "DRR 22/2022/A", art := "3", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2022-11-11", refs := [{ act := "DRR 22/2022/A", art := "3", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2022-11-11", refs := [{ act := "DRR 22/2022/A", art := "3", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2022-11-11", refs := [{ act := "DRR 22/2022/A", art := "3", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2022-11-11", refs := [{ act := "DRR 22/2022/A", art := "8", sub := "", ctx := "anexo" }, { act := "DRR 22/2022/A", art := "11", sub := "", ctx := "anexo" }, { act := "DRR 22/2022/A", art := "3", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2022-11-11", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2022-11-11", refs := [] }
] }

/-- Portaria 275/2022: Portaria n.º 275/2022 - Diário da República n.º 219/2022, Série I de 2022-11-14 -/
def a268795 : Act := { key := "Portaria 275/2022", title := "Portaria n.º 275/2022 - Diário da República n.º 219/2022, Série I de 2022-11-14", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "39", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "19-A", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "22", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "5", sub := "", ctx := "anexo" }, { act := "Portaria 275/2022", art := "37", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "14", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "5", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "33", sub := "n2/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "32", sub := "n2", ctx := "anexo" }, { act := "Portaria 275/2022", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "32", sub := "", ctx := "anexo" }, { act := "Portaria 275/2022", art := "37", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "16", sub := "", ctx := "anexo" }, { act := "Portaria 275/2022", art := "19", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 275/2022", art := "7", sub := "a", ctx := "anexo" }, { act := "Portaria 275/2022", art := "20", sub := "n2", ctx := "anexo" }] }
] }

/-- Portaria 276/2022: Portaria n.º 276/2022 - Diário da República n.º 219/2022, Série I de 2022-11-14 -/
def a268796 : Act := { key := "Portaria 276/2022", title := "Portaria n.º 276/2022 - Diário da República n.º 219/2022, Série I de 2022-11-14", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 276/2022", art := "1", sub := "", ctx := "decreto" }, { act := "DL 246/2007", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 276/2022", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-14", refs := [{ act := "Portaria 276/2022", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-14", refs := [] }
] }

/-- Portaria 277/2022: Portaria n.º 277/2022 - Diário da República n.º 220/2022, Série I de 2022-11-15 -/
def a268799 : Act := { key := "Portaria 277/2022", title := "Portaria n.º 277/2022 - Diário da República n.º 220/2022, Série I de 2022-11-15", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-15", refs := [{ act := "Portaria 173/2019", art := "4", sub := "n2", ctx := "" }, { act := "Portaria 173/2019", art := "4", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-15", refs := [{ act := "Portaria 277/2022", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-15", refs := [] }
] }

/-- Portaria 278/2022: Portaria n.º 278/2022 - Diário da República n.º 220/2022, Série I de 2022-11-15 -/
def a268800 : Act := { key := "Portaria 278/2022", title := "Portaria n.º 278/2022 - Diário da República n.º 220/2022, Série I de 2022-11-15", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-15", refs := [] }
] }

/-- RAR 77/2022: Resolução da Assembleia da República n.º 77/2022 - Diário da República n.º 221/2022, Série I de 2022-11-16 -/
def a268802 : Act := { key := "RAR 77/2022", title := "Resolução da Assembleia da República n.º 77/2022 - Diário da República n.º 221/2022, Série I de 2022-11-16", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2022-11-16", refs := [{ act := "RAR 77/2022", art := "3", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2022-11-16", refs := [{ act := "RAR 77/2022", art := "3", sub := "", ctx := "decreto" }] }
] }

/-- DLR 26/2022/A: Decreto Legislativo Regional n.º 26/2022/A - Diário da República n.º 221/2022, Série I de 2022-11-16 -/
def a268803 : Act := { key := "DLR 26/2022/A", title := "Decreto Legislativo Regional n.º 26/2022/A - Diário da República n.º 221/2022, Série I de 2022-11-16", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "6", sub := "", ctx := "anexo" }, { act := "DLR 26/2022/A", art := "8", sub := "", ctx := "anexo" }, { act := "DLR 26/2022/A", art := "10", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "4", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "8-A", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "8-B", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "8-C", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "8-D", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "8-E", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "8-F", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "4", sub := "n3", ctx := "anexo" }, { act := "DLR 26/2022/A", art := "5", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "5", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "20-A", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "4", sub := "n3", ctx := "anexo" }, { act := "DLR 26/2022/A", art := "5", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "23", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "28", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "47", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "48-A", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "2022-11-16", refs := [{ act := "DLR 26/2022/A", art := "36", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "2022-11-16", refs := [] },
    { ctx := "anexo", label := "58", status := .inForce, vigor := "2022-11-16", refs := [] }
] }

/-- Portaria 279/2022: Portaria n.º 279/2022 - Diário da República n.º 222/2022, Série I de 2022-11-17 -/
def a268807 : Act := { key := "Portaria 279/2022", title := "Portaria n.º 279/2022 - Diário da República n.º 222/2022, Série I de 2022-11-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-11-17", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-11-17", refs := [{ act := "Portaria 279/2022", art := "3", sub := "", ctx := "anexo" }, { act := "Portaria 279/2022", art := "7", sub := "", ctx := "anexo" }] }
] }

/-- Lei 20/2022: Lei n.º 20/2022 - Diário da República n.º 223/2022, Série I de 2022-11-18 -/
def a268808 : Act := { key := "Lei 20/2022", title := "Lei n.º 20/2022 - Diário da República n.º 223/2022, Série I de 2022-11-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-18", refs := [] }
] }

/-- Lei 21/2022: Lei n.º 21/2022 - Diário da República n.º 223/2022, Série I de 2022-11-18 -/
def a268809 : Act := { key := "Lei 21/2022", title := "Lei n.º 21/2022 - Diário da República n.º 223/2022, Série I de 2022-11-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-18", refs := [{ act := "Lei 12/2022", art := "103", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-18", refs := [] }
] }

/-- Lei 22/2022: Lei n.º 22/2022 - Diário da República n.º 224/2022, Série I de 2022-11-21 -/
def a268813 : Act := { key := "Lei 22/2022", title := "Lei n.º 22/2022 - Diário da República n.º 224/2022, Série I de 2022-11-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-21", refs := [] }
] }

/-- Lei 23/2022: Lei n.º 23/2022 - Diário da República n.º 224/2022, Série I de 2022-11-21 -/
def a268814 : Act := { key := "Lei 23/2022", title := "Lei n.º 23/2022 - Diário da República n.º 224/2022, Série I de 2022-11-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-21", refs := [] }
] }

/-- RCM 107-A/2022: Resolução do Conselho de Ministros n.º 107-A/2022 - Diário da República n.º 224/2022, 1º Suplemento, Série I de 2022-11-21 -/
def a268816 : Act := { key := "RCM 107-A/2022", title := "Resolução do Conselho de Ministros n.º 107-A/2022 - Diário da República n.º 224/2022, 1º Suplemento, Série I de 2022-11-21", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2022-11-21", refs := [{ act := "DL 33-A/2020", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2022-11-21", refs := [{ act := "DL 33-A/2020", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2022-11-21", refs := [{ act := "RCM 107-A/2022", art := "5", sub := "a", ctx := "anexo" }, { act := "DL 486/1999", art := "21", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2022-11-21", refs := [{ act := "RCM 107-A/2022", art := "5", sub := "a", ctx := "anexo" }, { act := "RCM 107-A/2022", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2022-11-21", refs := [{ act := "RCM 107-A/2022", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2022-11-21", refs := [{ act := "RCM 107-A/2022", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2022-11-21", refs := [{ act := "RCM 107-A/2022", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2022-11-21", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2022-11-21", refs := [] }
] }

/-- Portaria 281/2022: Portaria n.º 281/2022 - Diário da República n.º 225/2022, Série I de 2022-11-22 -/
def a268817 : Act := { key := "Portaria 281/2022", title := "Portaria n.º 281/2022 - Diário da República n.º 225/2022, Série I de 2022-11-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-22", refs := [] }
] }

/-- DLR 22/2022/M: Decreto Legislativo Regional n.º 22/2022/M - Diário da República n.º 225/2022, Série I de 2022-11-22 -/
def a268818 : Act := { key := "DLR 22/2022/M", title := "Decreto Legislativo Regional n.º 22/2022/M - Diário da República n.º 225/2022, Série I de 2022-11-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2022-11-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2022-11-22", refs := [] }
] }

end PtLaw.Acts