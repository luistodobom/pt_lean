import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Decreto 546/1972: Decreto n.º 546/72 - Diário do Governo n.º 296/1972, 1º Suplemento, Série I de 1972-12-22. -/
def a109056 : Act := { key := "Decreto 546/1972", title := "Decreto n.º 546/72 - Diário do Governo n.º 296/1972, 1º Suplemento, Série I de 1972-12-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 546/1972", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 546/1972", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 546/1972", art := "19", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 546/1972", art := "23", sub := "n2/b", ctx := "decreto" }, { act := "Decreto 546/1972", art := "23", sub := "n2/f", ctx := "decreto" }, { act := "Decreto 546/1972", art := "22", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 546/1972", art := "12", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 546/1972", art := "22", sub := "", ctx := "decreto" }, { act := "Decreto 546/1972", art := "23", sub := "", ctx := "decreto" }, { act := "Decreto 546/1972", art := "24", sub := "n1/c", ctx := "decreto" }, { act := "Decreto 546/1972", art := "34", sub := "", ctx := "decreto" }, { act := "Decreto 546/1972", art := "22", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 546/1972", art := "38", sub := "n2/b", ctx := "decreto" }, { act := "Decreto 546/1972", art := "38", sub := "n2/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 546/1972", art := "15", sub := "n1", ctx := "decreto" }, { act := "Decreto 546/1972", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1972-12-22", refs := [] }
] }

/-- Decreto 547/1972: Decreto n.º 547/72 - Diário do Governo n.º 296/1972, 1º Suplemento, Série I de 1972-12-22. -/
def a109057 : Act := { key := "Decreto 547/1972", title := "Decreto n.º 547/72 - Diário do Governo n.º 296/1972, 1º Suplemento, Série I de 1972-12-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 547/1972", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 547/1972", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 547/1972", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 547/1972", art := "23", sub := "n3/b", ctx := "decreto" }, { act := "Decreto 547/1972", art := "23", sub := "n3/c", ctx := "decreto" }, { act := "Decreto 547/1972", art := "22", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 547/1972", art := "12", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 547/1972", art := "22", sub := "n1", ctx := "decreto" }, { act := "Decreto 547/1972", art := "22", sub := "n2", ctx := "decreto" }, { act := "Decreto 547/1972", art := "23", sub := "", ctx := "decreto" }, { act := "Decreto 547/1972", art := "24", sub := "c", ctx := "decreto" }, { act := "Decreto 547/1972", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 547/1972", art := "38", sub := "n2/b", ctx := "decreto" }, { act := "Decreto 547/1972", art := "38", sub := "n2/c", ctx := "decreto" }, { act := "Decreto 547/1972", art := "38", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1972-12-22", refs := [{ act := "Decreto 547/1972", art := "15", sub := "n1", ctx := "decreto" }, { act := "Decreto 547/1972", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1972-12-22", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1972-12-22", refs := [] }
] }

/-- Portaria 765/1972: Portaria n.º 765/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23. -/
def a109060 : Act := { key := "Portaria 765/1972", title := "Portaria n.º 765/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23.", articles := [
    { ctx := "decreto", label := "317", status := .inForce, vigor := "1972-12-23", refs := [] }
] }

/-- Decreto 548/1972: Decreto n.º 548/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23. -/
def a109061 : Act := { key := "Decreto 548/1972", title := "Decreto n.º 548/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "380", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "381", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "550", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "430", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "432", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "442", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-23", refs := [{ act := "Decreto 548/1972", art := "193", sub := "", ctx := "decreto" }, { act := "Decreto 548/1972", art := "217", sub := "", ctx := "decreto" }, { act := "Decreto 548/1972", art := "235", sub := "", ctx := "decreto" }, { act := "Decreto 548/1972", art := "327", sub := "", ctx := "decreto" }, { act := "Decreto 548/1972", art := "328", sub := "", ctx := "decreto" }, { act := "Decreto 548/1972", art := "358", sub := "", ctx := "decreto" }, { act := "Decreto 548/1972", art := "364", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-23", refs := [{ act := "Decreto 548/1972", art := "550", sub := "n6", ctx := "decreto" }] }
] }

/-- Decreto 550/1972: Decreto n.º 550/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23. -/
def a109068 : Act := { key := "Decreto 550/1972", title := "Decreto n.º 550/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-23", refs := [] }
] }

/-- Decreto 551/1972: Decreto n.º 551/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23. -/
def a109069 : Act := { key := "Decreto 551/1972", title := "Decreto n.º 551/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-23", refs := [] }
] }

/-- Decreto 552/1972: Decreto n.º 552/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23. -/
def a109070 : Act := { key := "Decreto 552/1972", title := "Decreto n.º 552/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1972-12-23", refs := [] }
] }

/-- Portaria 770/1972: Portaria n.º 770/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23. -/
def a109074 : Act := { key := "Portaria 770/1972", title := "Portaria n.º 770/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23.", articles := [
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-23", refs := [] }
] }

/-- Decreto 553/1972: Decreto n.º 553/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23. -/
def a109078 : Act := { key := "Decreto 553/1972", title := "Decreto n.º 553/72 - Diário do Governo n.º 297/1972, Série I de 1972-12-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-23", refs := [] }
] }

/-- Decreto 556/1972: Decreto n.º 556/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26. -/
def a109083 : Act := { key := "Decreto 556/1972", title := "Decreto n.º 556/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-26", refs := [{ act := "DL 49410/1969", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-26", refs := [{ act := "DL 43825/1961", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-26", refs := [] }
] }

/-- Decreto 554/1972: Decreto n.º 554/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26. -/
def a109084 : Act := { key := "Decreto 554/1972", title := "Decreto n.º 554/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "500", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "316", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "1116", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 554/1972", art := "249", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "250", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "252", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "253", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 554/1972", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "24", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "165", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "178", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "330", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "331", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "333", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "334", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "335", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "337", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "341", sub := "", ctx := "decreto" }, { act := "Decreto 554/1972", art := "350", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 554/1972", art := "1116", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 554/1972", art := "4", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 554/1972", art := "2", sub := "n1", ctx := "decreto" }, { act := "Decreto 554/1972", art := "6", sub := "n8", ctx := "decreto" }] }
] }

/-- Decreto 555/1972: Decreto n.º 555/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26. -/
def a109085 : Act := { key := "Decreto 555/1972", title := "Decreto n.º 555/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 555/1972", art := "1", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 555/1972", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 555/1972", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-26", refs := [] }
] }

/-- Decreto 557/1972: Decreto n.º 557/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26. -/
def a109088 : Act := { key := "Decreto 557/1972", title := "Decreto n.º 557/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 48792/1968", art := "13", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-26", refs := [] }
] }

/-- Decreto 558/1972: Decreto n.º 558/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26. -/
def a109090 : Act := { key := "Decreto 558/1972", title := "Decreto n.º 558/72 - Diário do Governo n.º 298/1972, Série I de 1972-12-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 558/1972", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 558/1972", art := "11", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 558/1972", art := "12", sub := "c", ctx := "decreto" }, { act := "Decreto 558/1972", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 558/1972", art := "12", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 558/1972", art := "19", sub := "i", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 558/1972", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1972-12-26", refs := [{ act := "Decreto 558/1972", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-26", refs := [] }
] }

/-- Lei 6/1972: Lei n.º 6/72 - Diário do Governo n.º 299/1972, 1º Suplemento, Série I de 1972-12-27. -/
def a109092 : Act := { key := "Lei 6/1972", title := "Lei n.º 6/72 - Diário do Governo n.º 299/1972, 1º Suplemento, Série I de 1972-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-27", refs := [{ act := "DL 45399/1963", art := "3", sub := "", ctx := "" }, { act := "DL 45399/1963", art := "15", sub := "", ctx := "" }, { act := "DL 49410/1969", art := "8", sub := "n1/a", ctx := "" }, { act := "DL 44305/1962", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-27", refs := [] }
] }

/-- Decreto 559/1972: Decreto n.º 559/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27. -/
def a109095 : Act := { key := "Decreto 559/1972", title := "Decreto n.º 559/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-27", refs := [] }
] }

/-- Decreto 561/1972: Decreto n.º 561/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27. -/
def a109097 : Act := { key := "Decreto 561/1972", title := "Decreto n.º 561/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-27", refs := [] }
] }

/-- DL 562/1972: Decreto-Lei n.º 562/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27. -/
def a109099 : Act := { key := "DL 562/1972", title := "Decreto-Lei n.º 562/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-27", refs := [{ act := "DL 562/1972", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-27", refs := [{ act := "DL 562/1972", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-27", refs := [{ act := "DL 562/1972", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-27", refs := [{ act := "Decreto 44058/1961", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-27", refs := [{ act := "DL 562/1972", art := "1", sub := "", ctx := "" }, { act := "DL 562/1972", art := "8", sub := "", ctx := "" }, { act := "DL 562/1972", art := "11", sub := "", ctx := "" }, { act := "DL 562/1972", art := "2", sub := "", ctx := "" }, { act := "DL 49408/1969", art := "37", sub := "", ctx := "" }] }
] }

/-- Decreto 563/1972: Decreto n.º 563/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27. -/
def a109100 : Act := { key := "Decreto 563/1972", title := "Decreto n.º 563/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-27", refs := [{ act := "Decreto 563/1972", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-27", refs := [{ act := "Decreto 563/1972", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-27", refs := [{ act := "Decreto 563/1972", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-27", refs := [{ act := "Decreto 563/1972", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-27", refs := [{ act := "Decreto 563/1972", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-27", refs := [{ act := "Decreto 563/1972", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 563/1972", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1972-12-27", refs := [] }
] }

/-- Decreto 564/1972: Decreto n.º 564/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27. -/
def a109102 : Act := { key := "Decreto 564/1972", title := "Decreto n.º 564/72 - Diário do Governo n.º 299/1972, Série I de 1972-12-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1972-12-27", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-27", refs := [] }
] }

/-- Decreto 565/1972: Decreto n.º 565/72 - Diário do Governo n.º 300/1972, Série I de 1972-12-28. -/
def a109114 : Act := { key := "Decreto 565/1972", title := "Decreto n.º 565/72 - Diário do Governo n.º 300/1972, Série I de 1972-12-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "538", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "625", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "1158", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "1159", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "1160", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "1162", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "188", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "194", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "195", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "196", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "250", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-28", refs := [{ act := "Decreto 565/1972", art := "117", sub := "", ctx := "decreto" }, { act := "Decreto 565/1972", art := "176", sub := "", ctx := "decreto" }, { act := "Decreto 565/1972", art := "225", sub := "", ctx := "decreto" }, { act := "Decreto 565/1972", art := "308", sub := "", ctx := "decreto" }, { act := "Decreto 565/1972", art := "314", sub := "", ctx := "decreto" }, { act := "Decreto 565/1972", art := "331", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-28", refs := [{ act := "Decreto 565/1972", art := "356", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "349-B", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1972-12-28", refs := [{ act := "Decreto 565/1972", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 566/1972: Decreto n.º 566/72 - Diário do Governo n.º 300/1972, Série I de 1972-12-28. -/
def a109119 : Act := { key := "Decreto 566/1972", title := "Decreto n.º 566/72 - Diário do Governo n.º 300/1972, Série I de 1972-12-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-28", refs := [{ act := "DL 49367/1969", art := "18", sub := "", ctx := "" }, { act := "DL 49367/1969", art := "19", sub := "", ctx := "" }, { act := "Decreto 346/1970", art := "8", sub := "", ctx := "" }] }
] }

/-- Portaria 779/1972: Portaria n.º 779/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109127 : Act := { key := "Portaria 779/1972", title := "Portaria n.º 779/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 779/1972", art := "11", sub := "n3", ctx := "decreto" }, { act := "Portaria 779/1972", art := "11", sub := "n4", ctx := "decreto" }, { act := "Portaria 779/1972", art := "11", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- Portaria 780/1972: Portaria n.º 780/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109128 : Act := { key := "Portaria 780/1972", title := "Portaria n.º 780/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 780/1972", art := "5", sub := "n2/a", ctx := "decreto" }, { act := "Portaria 780/1972", art := "5", sub := "n3", ctx := "decreto" }, { act := "Portaria 780/1972", art := "5", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 780/1972", art := "7", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 780/1972", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 780/1972", art := "3", sub := "n3", ctx := "decreto" }, { act := "Portaria 780/1972", art := "3", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 780/1972", art := "6", sub := "n2", ctx := "decreto" }, { act := "Portaria 780/1972", art := "6", sub := "n3", ctx := "decreto" }, { act := "Portaria 780/1972", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 780/1972", art := "8", sub := "n2", ctx := "decreto" }, { act := "Portaria 780/1972", art := "8", sub := "n3", ctx := "decreto" }, { act := "Portaria 780/1972", art := "9", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- Portaria 781/1972: Portaria n.º 781/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109129 : Act := { key := "Portaria 781/1972", title := "Portaria n.º 781/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 781/1972", art := "5", sub := "n2/a", ctx := "decreto" }, { act := "Portaria 781/1972", art := "5", sub := "n2/b", ctx := "decreto" }, { act := "Portaria 781/1972", art := "5", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 781/1972", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 781/1972", art := "3", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 781/1972", art := "5", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 781/1972", art := "10", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- Portaria 782/1972: Portaria n.º 782/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109130 : Act := { key := "Portaria 782/1972", title := "Portaria n.º 782/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 782/1972", art := "3", sub := "n3", ctx := "decreto" }, { act := "Portaria 782/1972", art := "8", sub := "n3", ctx := "decreto" }] }
] }

/-- Portaria 783/1972: Portaria n.º 783/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109131 : Act := { key := "Portaria 783/1972", title := "Portaria n.º 783/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 783/1972", art := "2", sub := "n1/b", ctx := "decreto" }, { act := "Portaria 783/1972", art := "2", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 783/1972", art := "3", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 783/1972", art := "4", sub := "n2", ctx := "decreto" }, { act := "Portaria 783/1972", art := "4", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 783/1972", art := "3", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 783/1972", art := "3", sub := "n1/c", ctx := "decreto" }, { act := "Portaria 783/1972", art := "4", sub := "n3", ctx := "decreto" }, { act := "Portaria 783/1972", art := "4", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- Decreto 567/1972: Decreto n.º 567/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109133 : Act := { key := "Decreto 567/1972", title := "Decreto n.º 567/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "517", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 567/1972", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 567/1972", art := "21", sub := "", ctx := "decreto" }, { act := "Decreto 567/1972", art := "24", sub := "", ctx := "decreto" }, { act := "Decreto 567/1972", art := "217", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 567/1972", art := "517", sub := "n4", ctx := "decreto" }] }
] }

/-- Decreto 568/1972: Decreto n.º 568/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109134 : Act := { key := "Decreto 568/1972", title := "Decreto n.º 568/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "194", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "253", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 568/1972", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 568/1972", art := "339", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 569/1972: Decreto n.º 569/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109135 : Act := { key := "Decreto 569/1972", title := "Decreto n.º 569/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "16-A", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "182", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "205", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "207", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "265", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "335", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "336", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "337", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "338", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "349", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "350", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "366", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "406", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "408", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "411", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "432", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 569/1972", art := "182", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 570/1972: Decreto n.º 570/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109136 : Act := { key := "Decreto 570/1972", title := "Decreto n.º 570/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "748-A", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "750", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "751", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 570/1972", art := "359", sub := "", ctx := "decreto" }, { act := "Decreto 570/1972", art := "366", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 570/1972", art := "751", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 571/1972: Decreto-Lei n.º 571/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109139 : Act := { key := "DL 571/1972", title := "Decreto-Lei n.º 571/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [{ act := "DL 571/1972", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- Portaria 790/1972: Portaria n.º 790/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109145 : Act := { key := "Portaria 790/1972", title := "Portaria n.º 790/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "158", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- Decreto 572/1972: Decreto n.º 572/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109146 : Act := { key := "Decreto 572/1972", title := "Decreto n.º 572/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 572/1972", art := "4", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 572/1972", art := "4", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 572/1972", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 572/1972", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 572/1972", art := "54", sub := "", ctx := "" }, { act := "Decreto 572/1972", art := "50", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 572/1972", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Lei 100/2003", art := "364", sub := "", ctx := "" }, { act := "Lei 100/2003", art := "365", sub := "e", ctx := "" }] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Lei 100/2003", art := "461", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "1972-12-29", refs := [{ act := "DL 78/1987", art := "166", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Decreto 572/1972", art := "25", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "113", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "114", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- Portaria 792/1972: Portaria n.º 792/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29. -/
def a109150 : Act := { key := "Portaria 792/1972", title := "Portaria n.º 792/72 - Diário do Governo n.º 301/1972, Série I de 1972-12-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 792/1972", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 792/1972", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-29", refs := [{ act := "Portaria 792/1972", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1972-12-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-29", refs := [] }
] }

/-- DL 583/1972: Decreto-Lei n.º 583/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109155 : Act := { key := "DL 583/1972", title := "Decreto-Lei n.º 583/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1972-12-30", refs := [] }
] }

/-- DL 605/1972: Decreto-Lei n.º 605/72 - Diário do Governo n.º 302/1972, 2º Suplemento, Série I de 1972-12-30. -/
def a109156 : Act := { key := "DL 605/1972", title := "Decreto-Lei n.º 605/72 - Diário do Governo n.º 302/1972, 2º Suplemento, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1972-12-30", refs := [] }
] }

/-- DL 575/1972: Decreto-Lei n.º 575/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109157 : Act := { key := "DL 575/1972", title := "Decreto-Lei n.º 575/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1972-12-30", refs := [] }
] }

/-- DL 599/1972: Decreto-Lei n.º 599/72 - Diário do Governo n.º 302/1972, 2º Suplemento, Série I de 1972-12-30. -/
def a109158 : Act := { key := "DL 599/1972", title := "Decreto-Lei n.º 599/72 - Diário do Governo n.º 302/1972, 2º Suplemento, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "1", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "2", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "3", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "4", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "5", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "13", sub := "n2", ctx := "decreto" }, { act := "DL 599/1972", art := "5", sub := "n1/d", ctx := "decreto" }, { act := "DL 599/1972", art := "5", sub := "n1/e", ctx := "decreto" }, { act := "DL 599/1972", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1972-12-30", refs := [{ act := "Lei 6/1972", art := "9", sub := "g", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "7", sub := "n2", ctx := "decreto" }, { act := "DL 599/1972", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "7", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "10", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "7", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "13", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "5", sub := "", ctx := "decreto" }, { act := "DL 599/1972", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 599/1972", art := "10", sub := "", ctx := "decreto" }] }
] }

/-- DL 587/1972: Decreto-Lei n.º 587/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109159 : Act := { key := "DL 587/1972", title := "Decreto-Lei n.º 587/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 587/1972", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 587/1972", art := "2", sub := "", ctx := "" }] }
] }

/-- DL 573/1972: Decreto-Lei n.º 573/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109161 : Act := { key := "DL 573/1972", title := "Decreto-Lei n.º 573/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 368/1972", art := "82", sub := "", ctx := "" }, { act := "DL 368/1972", art := "46", sub := "n1/e", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 368/1972", art := "80", sub := "n2", ctx := "" }] }
] }

/-- DL 574/1972: Decreto-Lei n.º 574/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109162 : Act := { key := "DL 574/1972", title := "Decreto-Lei n.º 574/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 576/1972: Decreto n.º 576/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109163 : Act := { key := "Decreto 576/1972", title := "Decreto n.º 576/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 577/1972: Decreto n.º 577/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109164 : Act := { key := "Decreto 577/1972", title := "Decreto n.º 577/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "321", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "184", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "194", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "195", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "196", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "293", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "337", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [{ act := "Decreto 577/1972", art := "192", sub := "", ctx := "decreto" }, { act := "Decreto 577/1972", art := "213", sub := "", ctx := "decreto" }, { act := "Decreto 577/1972", art := "235", sub := "", ctx := "decreto" }, { act := "Decreto 577/1972", art := "257", sub := "", ctx := "decreto" }, { act := "Decreto 577/1972", art := "258", sub := "", ctx := "decreto" }, { act := "Decreto 577/1972", art := "366", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 578/1972: Decreto n.º 578/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109165 : Act := { key := "Decreto 578/1972", title := "Decreto n.º 578/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 579/1972: Decreto n.º 579/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109166 : Act := { key := "Decreto 579/1972", title := "Decreto n.º 579/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "123", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "124", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "128", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "130", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "134", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "135", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "136", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "137", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "141", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "142", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "143", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "154", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "155", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "167", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "169", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "253", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "274", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "278", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "280", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "283", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "284", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "285", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "286", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "287", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "290", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "291", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "292", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "303", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "307", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "308", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "309", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "311", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "312", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "313", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "315", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "316", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "317", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "320", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "328", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "329", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "330", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "388", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "406", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "407", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "409", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "410", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "411", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "416", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "417", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "419", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "431", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [{ act := "Decreto 579/1972", art := "4", sub := "", ctx := "decreto" }] }
] }

/-- DL 580/1972: Decreto-Lei n.º 580/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109171 : Act := { key := "DL 580/1972", title := "Decreto-Lei n.º 580/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 580/1972", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 581/1972: Decreto-Lei n.º 581/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109172 : Act := { key := "DL 581/1972", title := "Decreto-Lei n.º 581/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- DL 582/1972: Decreto-Lei n.º 582/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109173 : Act := { key := "DL 582/1972", title := "Decreto-Lei n.º 582/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 584/1972: Decreto n.º 584/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109177 : Act := { key := "Decreto 584/1972", title := "Decreto n.º 584/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 585/1972: Decreto n.º 585/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109178 : Act := { key := "Decreto 585/1972", title := "Decreto n.º 585/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 586/1972: Decreto n.º 586/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109179 : Act := { key := "Decreto 586/1972", title := "Decreto n.º 586/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 588/1972: Decreto n.º 588/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109180 : Act := { key := "Decreto 588/1972", title := "Decreto n.º 588/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 589/1972: Decreto n.º 589/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109182 : Act := { key := "Decreto 589/1972", title := "Decreto n.º 589/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1972-12-30", refs := [{ act := "DL 43913/1961", art := "20", sub := "", ctx := "" }, { act := "DL 43913/1961", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "154", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "155", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "339", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "340", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "341", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "342", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Portaria 803/1972: Portaria n.º 803/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109186 : Act := { key := "Portaria 803/1972", title := "Portaria n.º 803/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1972-12-30", refs := [{ act := "Portaria 803/1972", art := "13", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 590/1972: Decreto n.º 590/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109188 : Act := { key := "Decreto 590/1972", title := "Decreto n.º 590/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 591/1972: Decreto n.º 591/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109189 : Act := { key := "Decreto 591/1972", title := "Decreto n.º 591/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 592/1972: Decreto n.º 592/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109190 : Act := { key := "Decreto 592/1972", title := "Decreto n.º 592/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 593/1972: Decreto n.º 593/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109191 : Act := { key := "Decreto 593/1972", title := "Decreto n.º 593/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

/-- Decreto 594/1972: Decreto n.º 594/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30. -/
def a109193 : Act := { key := "Decreto 594/1972", title := "Decreto n.º 594/72 - Diário do Governo n.º 302/1972, Série I de 1972-12-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1972-12-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1972-12-30", refs := [] }
] }

end PtLaw.Acts