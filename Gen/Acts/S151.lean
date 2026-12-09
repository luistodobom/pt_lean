import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 46192/1965: Decreto-Lei n.º 46192 - Diário do Governo n.º 40/1965, Série I de 1965-02-17. -/
def a91550 : Act := { key := "DL 46192/1965", title := "Decreto-Lei n.º 46192 - Diário do Governo n.º 40/1965, Série I de 1965-02-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-17", refs := [] }
] }

/-- DL 46193/1965: Decreto-Lei n.º 46193 - Diário do Governo n.º 41/1965, Série I de 1965-02-18. -/
def a91553 : Act := { key := "DL 46193/1965", title := "Decreto-Lei n.º 46193 - Diário do Governo n.º 41/1965, Série I de 1965-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 78/1987", art := "166", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 78/1987", art := "168", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "4", sub := "", ctx := "decreto" }, { act := "DL 46193/1965", art := "19", sub := "", ctx := "decreto" }, { act := "DL 48/1995", art := "188", sub := "", ctx := "" }, { act := "DL 48/1995", art := "242", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "39", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 48/1995", art := "236", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 78/1987", art := "250", sub := "", ctx := "" }, { act := "DL 78/1987", art := "252", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "33", sub := "", ctx := "decreto" }, { act := "DL 46193/1965", art := "48", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "42", sub := "", ctx := "decreto" }, { act := "DL 46193/1965", art := "46", sub := "", ctx := "decreto" }, { act := "DL 46193/1965", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "46", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 46193/1965", art := "33", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 46194/1965: Decreto n.º 46194 - Diário do Governo n.º 41/1965, Série I de 1965-02-18. -/
def a91554 : Act := { key := "Decreto 46194/1965", title := "Decreto n.º 46194 - Diário do Governo n.º 41/1965, Série I de 1965-02-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "8", sub := "l", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "8", sub := "m", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "8", sub := "n", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "8", sub := "o", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "8", sub := "p", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 78/1987", art := "166", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 78/1987", art := "168", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "27", sub := "", ctx := "decreto" }, { act := "DL 48/1995", art := "188", sub := "", ctx := "" }, { act := "DL 48/1995", art := "242", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "79", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 48/1995", art := "290", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "35", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "56", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "110", sub := "", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 78/1987", art := "166", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 48/1995", art := "236", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1965-02-18", refs := [{ act := "DL 78/1987", art := "250", sub := "", ctx := "" }, { act := "DL 78/1987", art := "252", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "110", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "110", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "110", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "113", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "114", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "72", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "120", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "72", sub := "", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "121", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "121", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "115", sub := "", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "119", sub := "", ctx := "decreto" }, { act := "Decreto 46194/1965", art := "120", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "122", status := .inForce, vigor := "1965-02-18", refs := [{ act := "Decreto 46194/1965", art := "119", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "123", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "124", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "125", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "126", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "127", status := .inForce, vigor := "1965-02-18", refs := [] },
    { ctx := "decreto", label := "128", status := .inForce, vigor := "1965-02-18", refs := [] }
] }

/-- DL 46195/1965: Decreto-Lei n.º 46195 - Diário do Governo n.º 43/1965, Série I de 1965-02-20. -/
def a91561 : Act := { key := "DL 46195/1965", title := "Decreto-Lei n.º 46195 - Diário do Governo n.º 43/1965, Série I de 1965-02-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-20", refs := [{ act := "DL 46195/1965", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-02-20", refs := [{ act := "DL 44941/1963", art := "1", sub := "d", ctx := "" }, { act := "DL 44941/1963", art := "1", sub := "h", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-02-20", refs := [] }
] }

/-- Portaria 21117/1965: Portaria n.º 21117 - Diário do Governo n.º 43/1965, Série I de 1965-02-20. -/
def a91562 : Act := { key := "Portaria 21117/1965", title := "Portaria n.º 21117 - Diário do Governo n.º 43/1965, Série I de 1965-02-20.", articles := [
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-20", refs := [] }
] }

/-- Portaria 21118/1965: Portaria n.º 21118 - Diário do Governo n.º 43/1965, Série I de 1965-02-20. -/
def a91563 : Act := { key := "Portaria 21118/1965", title := "Portaria n.º 21118 - Diário do Governo n.º 43/1965, Série I de 1965-02-20.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-20", refs := [{ act := "Portaria 21118/1965", art := "5", sub := "n1", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "5", sub := "n2", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "5", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "6-A", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-20", refs := [{ act := "Portaria 21118/1965", art := "6", sub := "n1", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-20", refs := [{ act := "Portaria 21118/1965", art := "7", sub := "n2", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "7", sub := "n3", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "7", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-02-20", refs := [{ act := "Portaria 21118/1965", art := "8", sub := "n2", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "8", sub := "n3", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "8", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-02-20", refs := [{ act := "Portaria 21118/1965", art := "9", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-02-20", refs := [{ act := "Portaria 21118/1965", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "5", sub := "n2", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "5", sub := "n4", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "6", sub := "n1", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "7", sub := "n2", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "7", sub := "n3", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "7", sub := "n4", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "10", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-02-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-02-20", refs := [{ act := "Portaria 21118/1965", art := "13", sub := "n2", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "13", sub := "n4", ctx := "decreto" }, { act := "Portaria 21118/1965", art := "13", sub := "n5", ctx := "decreto" }] }
] }

/-- DL 46196/1965: Decreto-Lei n.º 46196 - Diário do Governo n.º 44/1965, Série I de 1965-02-22. -/
def a91566 : Act := { key := "DL 46196/1965", title := "Decreto-Lei n.º 46196 - Diário do Governo n.º 44/1965, Série I de 1965-02-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-22", refs := [{ act := "DL 46196/1965", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-02-22", refs := [] }
] }

/-- DL 46197/1965: Decreto-Lei n.º 46197 - Diário do Governo n.º 45/1965, Série I de 1965-02-23. -/
def a91569 : Act := { key := "DL 46197/1965", title := "Decreto-Lei n.º 46197 - Diário do Governo n.º 45/1965, Série I de 1965-02-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-23", refs := [{ act := "DL 46197/1965", art := "137", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-23", refs := [{ act := "DL 46197/1965", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-23", refs := [] }
] }

/-- Portaria 21124/1965: Portaria n.º 21124 - Diário do Governo n.º 45/1965, Série I de 1965-02-23. -/
def a91571 : Act := { key := "Portaria 21124/1965", title := "Portaria n.º 21124 - Diário do Governo n.º 45/1965, Série I de 1965-02-23.", articles := [
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1965-02-23", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1965-02-23", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1965-02-23", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1965-02-23", refs := [{ act := "Portaria 21124/1965", art := "72", sub := "", ctx := "decreto" }] }
] }

/-- DL 46198/1965: Decreto-Lei n.º 46198 - Diário do Governo n.º 46/1965, Série I de 1965-02-24. -/
def a91574 : Act := { key := "DL 46198/1965", title := "Decreto-Lei n.º 46198 - Diário do Governo n.º 46/1965, Série I de 1965-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-24", refs := [] }
] }

/-- DL 46199/1965: Decreto-Lei n.º 46199 - Diário do Governo n.º 47/1965, Série I de 1965-02-25. -/
def a91577 : Act := { key := "DL 46199/1965", title := "Decreto-Lei n.º 46199 - Diário do Governo n.º 47/1965, Série I de 1965-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-02-25", refs := [{ act := "DL 46199/1965", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-02-25", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-02-25", refs := [{ act := "DL 46199/1965", art := "4", sub := "", ctx := "decreto" }] }
] }

/-- DL 46200/1965: Decreto-Lei n.º 46200 - Diário do Governo n.º 47/1965, Série I de 1965-02-25. -/
def a91579 : Act := { key := "DL 46200/1965", title := "Decreto-Lei n.º 46200 - Diário do Governo n.º 47/1965, Série I de 1965-02-25.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-25", refs := [] }
] }

/-- DL 46201/1965: Decreto-Lei n.º 46201 - Diário do Governo n.º 47/1965, Série I de 1965-02-25. -/
def a91581 : Act := { key := "DL 46201/1965", title := "Decreto-Lei n.º 46201 - Diário do Governo n.º 47/1965, Série I de 1965-02-25.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-25", refs := [{ act := "DL 46201/1965", art := "1", sub := "n1", ctx := "decreto" }, { act := "DL 46201/1965", art := "11", sub := "n1", ctx := "decreto" }, { act := "DL 46201/1965", art := "9", sub := "n1", ctx := "decreto" }, { act := "DL 46201/1965", art := "10", sub := "n1", ctx := "decreto" }] }
] }

/-- Decreto 46202/1965: Decreto n.º 46202 - Diário do Governo n.º 47/1965, Série I de 1965-02-25. -/
def a91582 : Act := { key := "Decreto 46202/1965", title := "Decreto n.º 46202 - Diário do Governo n.º 47/1965, Série I de 1965-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-25", refs := [{ act := "Decreto 46202/1965", art := "343", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-25", refs := [{ act := "Decreto 46202/1965", art := "329", sub := "", ctx := "decreto" }, { act := "Decreto 46202/1965", art := "344", sub := "", ctx := "decreto" }] }
] }

/-- DL 46203/1965: Decreto-Lei n.º 46203 - Diário do Governo n.º 48/1965, Série I de 1965-02-26. -/
def a91587 : Act := { key := "DL 46203/1965", title := "Decreto-Lei n.º 46203 - Diário do Governo n.º 48/1965, Série I de 1965-02-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-26", refs := [{ act := "DL 46203/1965", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-26", refs := [] }
] }

/-- DL 46204/1965: Decreto-Lei n.º 46204 - Diário do Governo n.º 48/1965, Série I de 1965-02-26. -/
def a91588 : Act := { key := "DL 46204/1965", title := "Decreto-Lei n.º 46204 - Diário do Governo n.º 48/1965, Série I de 1965-02-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-26", refs := [{ act := "DL 46204/1965", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-26", refs := [{ act := "DL 46204/1965", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-26", refs := [{ act := "DL 46204/1965", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-26", refs := [{ act := "DL 46204/1965", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-26", refs := [] }
] }

/-- Decreto 46205/1965: Decreto n.º 46205 - Diário do Governo n.º 48/1965, Série I de 1965-02-26. -/
def a91589 : Act := { key := "Decreto 46205/1965", title := "Decreto n.º 46205 - Diário do Governo n.º 48/1965, Série I de 1965-02-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-26", refs := [{ act := "DL 43825/1961", art := "28", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-26", refs := [{ act := "DL 43825/1961", art := "28", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-26", refs := [{ act := "Decreto 46205/1965", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 46205/1965", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-02-26", refs := [{ act := "Decreto 46205/1965", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1965-02-26", refs := [{ act := "Decreto 46205/1965", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1965-02-26", refs := [{ act := "Decreto 46205/1965", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto 46205/1965", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1965-02-26", refs := [{ act := "Decreto 46205/1965", art := "18", sub := "", ctx := "decreto" }, { act := "Decreto 46205/1965", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1965-02-26", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1965-02-26", refs := [] }
] }

/-- DL 46206/1965: Decreto-Lei n.º 46206 - Diário do Governo n.º 49/1965, Série I de 1965-02-27. -/
def a91590 : Act := { key := "DL 46206/1965", title := "Decreto-Lei n.º 46206 - Diário do Governo n.º 49/1965, Série I de 1965-02-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-02-27", refs := [] }
] }

/-- Decreto 46207/1965: Decreto n.º 46207 - Diário do Governo n.º 49/1965, Série I de 1965-02-27. -/
def a91591 : Act := { key := "Decreto 46207/1965", title := "Decreto n.º 46207 - Diário do Governo n.º 49/1965, Série I de 1965-02-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-02-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-02-27", refs := [] }
] }

/-- DL 46208/1965: Decreto-Lei n.º 46208 - Diário do Governo n.º 49/1965, Série I de 1965-02-27. -/
def a91592 : Act := { key := "DL 46208/1965", title := "Decreto-Lei n.º 46208 - Diário do Governo n.º 49/1965, Série I de 1965-02-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-27", refs := [{ act := "DL 46208/1965", art := "24", sub := "", ctx := "decreto" }] }
] }

/-- DL 46209/1965: Decreto-Lei n.º 46209 - Diário do Governo n.º 49/1965, Série I de 1965-02-27. -/
def a91594 : Act := { key := "DL 46209/1965", title := "Decreto-Lei n.º 46209 - Diário do Governo n.º 49/1965, Série I de 1965-02-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-02-27", refs := [] }
] }

/-- DL 46210/1965: Decreto-Lei n.º 46210 - Diário do Governo n.º 50/1965, Série I de 1965-03-01. -/
def a91598 : Act := { key := "DL 46210/1965", title := "Decreto-Lei n.º 46210 - Diário do Governo n.º 50/1965, Série I de 1965-03-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-01", refs := [] }
] }

/-- Decreto 46211/1965: Decreto n.º 46211 - Diário do Governo n.º 50/1965, Série I de 1965-03-01. -/
def a91599 : Act := { key := "Decreto 46211/1965", title := "Decreto n.º 46211 - Diário do Governo n.º 50/1965, Série I de 1965-03-01.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-01", refs := [] }
] }

/-- Decreto 46212/1965: Decreto n.º 46212 - Diário do Governo n.º 50/1965, Série I de 1965-03-01. -/
def a91600 : Act := { key := "Decreto 46212/1965", title := "Decreto n.º 46212 - Diário do Governo n.º 50/1965, Série I de 1965-03-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-01", refs := [] }
] }

/-- Decreto 46213/1965: Decreto n.º 46213 - Diário do Governo n.º 51/1965, Série I de 1965-03-02. -/
def a91603 : Act := { key := "Decreto 46213/1965", title := "Decreto n.º 46213 - Diário do Governo n.º 51/1965, Série I de 1965-03-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-03-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-03-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-03-02", refs := [] }
] }

/-- DL 46214/1965: Decreto-Lei n.º 46214 - Diário do Governo n.º 52/1965, Série I de 1965-03-03. -/
def a91609 : Act := { key := "DL 46214/1965", title := "Decreto-Lei n.º 46214 - Diário do Governo n.º 52/1965, Série I de 1965-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-03", refs := [{ act := "DL 46214/1965", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-03", refs := [] }
] }

/-- Decreto 46215/1965: Decreto n.º 46215 - Diário do Governo n.º 52/1965, Série I de 1965-03-03. -/
def a91611 : Act := { key := "Decreto 46215/1965", title := "Decreto n.º 46215 - Diário do Governo n.º 52/1965, Série I de 1965-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-03", refs := [] }
] }

/-- Decreto 46216/1965: Decreto n.º 46216 - Diário do Governo n.º 52/1965, Série I de 1965-03-03. -/
def a91612 : Act := { key := "Decreto 46216/1965", title := "Decreto n.º 46216 - Diário do Governo n.º 52/1965, Série I de 1965-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-03", refs := [] }
] }

/-- Portaria 21138/1965: Portaria n.º 21138 - Diário do Governo n.º 52/1965, Série I de 1965-03-03. -/
def a91615 : Act := { key := "Portaria 21138/1965", title := "Portaria n.º 21138 - Diário do Governo n.º 52/1965, Série I de 1965-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-03-03", refs := [] }
] }

/-- Portaria 21139/1965: Portaria n.º 21139 - Diário do Governo n.º 53/1965, Série I de 1965-03-04. -/
def a91619 : Act := { key := "Portaria 21139/1965", title := "Portaria n.º 21139 - Diário do Governo n.º 53/1965, Série I de 1965-03-04.", articles := [
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1965-03-04", refs := [] }
] }

/-- Portaria 21142/1965: Portaria n.º 21142 - Diário do Governo n.º 53/1965, Série I de 1965-03-04. -/
def a91625 : Act := { key := "Portaria 21142/1965", title := "Portaria n.º 21142 - Diário do Governo n.º 53/1965, Série I de 1965-03-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-04", refs := [] }
] }

/-- Portaria 21143/1965: Portaria n.º 21143 - Diário do Governo n.º 53/1965, Série I de 1965-03-04. -/
def a91626 : Act := { key := "Portaria 21143/1965", title := "Portaria n.º 21143 - Diário do Governo n.º 53/1965, Série I de 1965-03-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-03-04", refs := [] }
] }

/-- Decreto 46217/1965: Decreto n.º 46217 - Diário do Governo n.º 54/1965, Série I de 1965-03-05. -/
def a91634 : Act := { key := "Decreto 46217/1965", title := "Decreto n.º 46217 - Diário do Governo n.º 54/1965, Série I de 1965-03-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-05", refs := [] }
] }

/-- Decreto 46218/1965: Decreto n.º 46218 - Diário do Governo n.º 54/1965, Série I de 1965-03-05. -/
def a91635 : Act := { key := "Decreto 46218/1965", title := "Decreto n.º 46218 - Diário do Governo n.º 54/1965, Série I de 1965-03-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-05", refs := [] }
] }

/-- DL 46219/1965: Decreto-Lei n.º 46219 - Diário do Governo n.º 56/1965, Série I de 1965-03-08. -/
def a91648 : Act := { key := "DL 46219/1965", title := "Decreto-Lei n.º 46219 - Diário do Governo n.º 56/1965, Série I de 1965-03-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-08", refs := [] }
] }

/-- DL 46220/1965: Decreto-Lei n.º 46220 - Diário do Governo n.º 57/1965, Série I de 1965-03-09. -/
def a91657 : Act := { key := "DL 46220/1965", title := "Decreto-Lei n.º 46220 - Diário do Governo n.º 57/1965, Série I de 1965-03-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-09", refs := [] }
] }

/-- Portaria 21160/1965: Portaria n.º 21160 - Diário do Governo n.º 58/1965, Série I de 1965-03-10. -/
def a91658 : Act := { key := "Portaria 21160/1965", title := "Portaria n.º 21160 - Diário do Governo n.º 58/1965, Série I de 1965-03-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-10", refs := [] }
] }

/-- DL 46221/1965: Decreto-Lei n.º 46221 - Diário do Governo n.º 59/1965, Série I de 1965-03-11. -/
def a91663 : Act := { key := "DL 46221/1965", title := "Decreto-Lei n.º 46221 - Diário do Governo n.º 59/1965, Série I de 1965-03-11.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-11", refs := [] }
] }

/-- Decreto 46222/1965: Decreto n.º 46222 - Diário do Governo n.º 61/1965, Série I de 1965-03-13. -/
def a91667 : Act := { key := "Decreto 46222/1965", title := "Decreto n.º 46222 - Diário do Governo n.º 61/1965, Série I de 1965-03-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-13", refs := [{ act := "Decreto 46222/1965", art := "92", sub := "n1", ctx := "decreto" }, { act := "Decreto 46222/1965", art := "87", sub := "n1", ctx := "decreto" }, { act := "Decreto 46222/1965", art := "90", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-13", refs := [{ act := "Decreto 46222/1965", art := "70", sub := "", ctx := "decreto" }, { act := "Decreto 46222/1965", art := "92", sub := "n1", ctx := "decreto" }] }
] }

/-- Decreto 46223/1965: Decreto n.º 46223 - Diário do Governo n.º 61/1965, Série I de 1965-03-13. -/
def a91668 : Act := { key := "Decreto 46223/1965", title := "Decreto n.º 46223 - Diário do Governo n.º 61/1965, Série I de 1965-03-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-13", refs := [] }
] }

/-- Decreto 46224/1965: Decreto n.º 46224 - Diário do Governo n.º 61/1965, Série I de 1965-03-13. -/
def a91670 : Act := { key := "Decreto 46224/1965", title := "Decreto n.º 46224 - Diário do Governo n.º 61/1965, Série I de 1965-03-13.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-13", refs := [] }
] }

/-- Portaria 21164/1965: Portaria n.º 21164 - Diário do Governo n.º 61/1965, Série I de 1965-03-13. -/
def a91671 : Act := { key := "Portaria 21164/1965", title := "Portaria n.º 21164 - Diário do Governo n.º 61/1965, Série I de 1965-03-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-13", refs := [] }
] }

/-- Decreto 46225/1965: Decreto n.º 46225 - Diário do Governo n.º 61/1965, Série I de 1965-03-13. -/
def a91672 : Act := { key := "Decreto 46225/1965", title := "Decreto n.º 46225 - Diário do Governo n.º 61/1965, Série I de 1965-03-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-13", refs := [] }
] }

/-- Decreto 46226/1965: Decreto n.º 46226 - Diário do Governo n.º 62/1965, Série I de 1965-03-15. -/
def a91674 : Act := { key := "Decreto 46226/1965", title := "Decreto n.º 46226 - Diário do Governo n.º 62/1965, Série I de 1965-03-15.", articles := [
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1965-03-15", refs := [] }
] }

/-- Decreto 46227/1965: Decreto n.º 46227 - Diário do Governo n.º 63/1965, Série I de 1965-03-16. -/
def a91681 : Act := { key := "Decreto 46227/1965", title := "Decreto n.º 46227 - Diário do Governo n.º 63/1965, Série I de 1965-03-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-16", refs := [{ act := "Decreto 46227/1965", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-16", refs := [{ act := "Decreto 46227/1965", art := "3", sub := "", ctx := "decreto" }] }
] }

/-- DL 46228/1965: Decreto-Lei n.º 46228 - Diário do Governo n.º 63/1965, Série I de 1965-03-16. -/
def a91684 : Act := { key := "DL 46228/1965", title := "Decreto-Lei n.º 46228 - Diário do Governo n.º 63/1965, Série I de 1965-03-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-16", refs := [] }
] }

/-- Decreto 46229/1965: Decreto n.º 46229 - Diário do Governo n.º 63/1965, Série I de 1965-03-16. -/
def a91685 : Act := { key := "Decreto 46229/1965", title := "Decreto n.º 46229 - Diário do Governo n.º 63/1965, Série I de 1965-03-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-16", refs := [] }
] }

/-- Decreto 46230/1965: Decreto n.º 46230 - Diário do Governo n.º 63/1965, Série I de 1965-03-16. -/
def a91686 : Act := { key := "Decreto 46230/1965", title := "Decreto n.º 46230 - Diário do Governo n.º 63/1965, Série I de 1965-03-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-16", refs := [] }
] }

/-- Decreto 46231/1965: Decreto n.º 46231 - Diário do Governo n.º 63/1965, Série I de 1965-03-16. -/
def a91687 : Act := { key := "Decreto 46231/1965", title := "Decreto n.º 46231 - Diário do Governo n.º 63/1965, Série I de 1965-03-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-16", refs := [] }
] }

/-- Decreto 46232/1965: Decreto n.º 46232 - Diário do Governo n.º 63/1965, Série I de 1965-03-16. -/
def a91688 : Act := { key := "Decreto 46232/1965", title := "Decreto n.º 46232 - Diário do Governo n.º 63/1965, Série I de 1965-03-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-16", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1965-03-16", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1965-03-16", refs := [] }
] }

/-- DL 46233/1965: Decreto-Lei n.º 46233 - Diário do Governo n.º 64/1965, Série I de 1965-03-17. -/
def a91693 : Act := { key := "DL 46233/1965", title := "Decreto-Lei n.º 46233 - Diário do Governo n.º 64/1965, Série I de 1965-03-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-17", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1965-03-17", refs := [] },
    { ctx := "decreto", label := "544", status := .inForce, vigor := "1965-03-17", refs := [] }
] }

/-- Portaria 21170/1965: Portaria n.º 21170 - Diário do Governo n.º 64/1965, Série I de 1965-03-17. -/
def a91696 : Act := { key := "Portaria 21170/1965", title := "Portaria n.º 21170 - Diário do Governo n.º 64/1965, Série I de 1965-03-17.", articles := [
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-17", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-03-17", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1965-03-17", refs := [] }
] }

/-- Portaria 21171/1965: Portaria n.º 21171 - Diário do Governo n.º 64/1965, Série I de 1965-03-17. -/
def a91697 : Act := { key := "Portaria 21171/1965", title := "Portaria n.º 21171 - Diário do Governo n.º 64/1965, Série I de 1965-03-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-17", refs := [] }
] }

/-- DL 46235/1965: Decreto-Lei n.º 46235 - Diário do Governo n.º 65/1965, Série I de 1965-03-18. -/
def a91703 : Act := { key := "DL 46235/1965", title := "Decreto-Lei n.º 46235 - Diário do Governo n.º 65/1965, Série I de 1965-03-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "14", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "23", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "24", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "23", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "24", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "37", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "38", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "31", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "40", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "44", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "49", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "42", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "43", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "44", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "45", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "46", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "48", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1965-03-18", refs := [{ act := "DL 46235/1965", art := "42", sub := "", ctx := "decreto" }, { act := "DL 46235/1965", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 46234/1965: Decreto-Lei n.º 46234 - Diário do Governo n.º 65/1965, Série I de 1965-03-18. -/
def a91706 : Act := { key := "DL 46234/1965", title := "Decreto-Lei n.º 46234 - Diário do Governo n.º 65/1965, Série I de 1965-03-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1965-03-18", refs := [] }
] }

/-- Decreto 46236/1965: Decreto n.º 46236 - Diário do Governo n.º 65/1965, Série I de 1965-03-18. -/
def a91709 : Act := { key := "Decreto 46236/1965", title := "Decreto n.º 46236 - Diário do Governo n.º 65/1965, Série I de 1965-03-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-18", refs := [{ act := "Decreto 46236/1965", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-18", refs := [] }
] }

/-- DL 46256/1965: Decreto-Lei n.º 46256 - Diário do Governo n.º 66/1965, Série I de 1965-03-19. -/
def a91714 : Act := { key := "DL 46256/1965", title := "Decreto-Lei n.º 46256 - Diário do Governo n.º 66/1965, Série I de 1965-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46256/1965", art := "4", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46256/1965", art := "6", sub := "", ctx := "decreto" }, { act := "DL 46256/1965", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-03-19", refs := [] }
] }

/-- DL 46257/1965: Decreto-Lei n.º 46257 - Diário do Governo n.º 66/1965, Série I de 1965-03-19. -/
def a91716 : Act := { key := "DL 46257/1965", title := "Decreto-Lei n.º 46257 - Diário do Governo n.º 66/1965, Série I de 1965-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46257/1965", art := "17", sub := "", ctx := "" }, { act := "DL 46257/1965", art := "21", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46257/1965", art := "20", sub := "n4", ctx := "decreto" }, { act := "DL 46257/1965", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46257/1965", art := "19", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46257/1965", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46257/1965", art := "20", sub := "", ctx := "decreto" }, { act := "DL 46257/1965", art := "19", sub := "", ctx := "decreto" }, { act := "DL 46257/1965", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46257/1965", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46257/1965", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1965-03-19", refs := [] }
] }

/-- Decreto 46252/1965: Decreto n.º 46252 - Diário do Governo n.º 66/1965, Série I de 1965-03-19. -/
def a91717 : Act := { key := "Decreto 46252/1965", title := "Decreto n.º 46252 - Diário do Governo n.º 66/1965, Série I de 1965-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "3-I", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "14-I", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1965-03-19", refs := [{ act := "Decreto 46252/1965", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1965-03-19", refs := [{ act := "Decreto 46252/1965", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "30", sub := "n1", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "12", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1965-03-19", refs := [{ act := "Decreto 46252/1965", art := "15", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "16", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "17", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "18", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "20", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "11", sub := "n3", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "21", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "22", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "23", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "24", sub := "", ctx := "decreto" }, { act := "Decreto 46252/1965", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1965-03-19", refs := [{ act := "Decreto 46252/1965", art := "25", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1965-03-19", refs := [] }
] }

/-- DL 46243/1965: Decreto-Lei n.º 46243 - Diário do Governo n.º 66/1965, Série I de 1965-03-19. -/
def a91718 : Act := { key := "DL 46243/1965", title := "Decreto-Lei n.º 46243 - Diário do Governo n.º 66/1965, Série I de 1965-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46243/1965", art := "48", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46243/1965", art := "48", sub := "", ctx := "" }, { act := "DL 46243/1965", art := "89", sub := "", ctx := "" }, { act := "DL 46243/1965", art := "17", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "17", sub := "", ctx := "" }, { act := "DL 46243/1965", art := "6", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "14", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "16", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "22", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "28", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "31", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "36", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "58", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "65", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "72", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "73", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "75", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "86", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "91", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "97", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "66", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "1965-03-19", refs := [{ act := "DL 46243/1965", art := "48", sub := "", ctx := "" }, { act := "DL 46243/1965", art := "111", sub := "", ctx := "decreto" }, { act := "DL 46243/1965", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1965-03-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1965-03-19", refs := [] }
] }

end PtLaw.Acts