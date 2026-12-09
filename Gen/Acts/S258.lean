import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 192/1973: Decreto-Lei n.º 192/73 - Diário do Governo n.º 101/1973, Série I de 1973-04-30. -/
def a110100 : Act := { key := "DL 192/1973", title := "Decreto-Lei n.º 192/73 - Diário do Governo n.º 101/1973, Série I de 1973-04-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-04-30", refs := [{ act := "DL 192/1973", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1973-04-30", refs := [{ act := "DL 192/1973", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1973-04-30", refs := [{ act := "DL 192/1973", art := "3", sub := "n2", ctx := "decreto" }, { act := "DL 192/1973", art := "12", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1973-04-30", refs := [{ act := "DL 192/1973", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1973-04-30", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1973-04-30", refs := [{ act := "DL 192/1973", art := "25", sub := "n1", ctx := "decreto" }] }
] }

/-- Decreto 194/1973: Decreto n.º 194/73 - Diário do Governo n.º 102/1973, Série I de 1973-05-01. -/
def a110107 : Act := { key := "Decreto 194/1973", title := "Decreto n.º 194/73 - Diário do Governo n.º 102/1973, Série I de 1973-05-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-01", refs := [] }
] }

/-- Decreto 195/1973: Decreto n.º 195/73 - Diário do Governo n.º 103/1973, Série I de 1973-05-02. -/
def a110112 : Act := { key := "Decreto 195/1973", title := "Decreto n.º 195/73 - Diário do Governo n.º 103/1973, Série I de 1973-05-02.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-02", refs := [{ act := "Decreto 28/1970", art := "1", sub := "", ctx := "" }] }
] }

/-- Decreto 199/1973: Decreto n.º 199/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03. -/
def a110115 : Act := { key := "Decreto 199/1973", title := "Decreto n.º 199/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1973-05-03", refs := [] }
] }

/-- Decreto 198/1973: Decreto n.º 198/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03. -/
def a110116 : Act := { key := "Decreto 198/1973", title := "Decreto n.º 198/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-03", refs := [{ act := "DL 44063/1961", art := "48", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-03", refs := [] }
] }

/-- Decreto 196/1973: Decreto n.º 196/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03. -/
def a110117 : Act := { key := "Decreto 196/1973", title := "Decreto n.º 196/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-03", refs := [{ act := "Decreto 196/1973", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1973-05-03", refs := [{ act := "Decreto 196/1973", art := "12", sub := "", ctx := "decreto" }, { act := "Decreto 196/1973", art := "22", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 197/1973: Decreto n.º 197/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03. -/
def a110118 : Act := { key := "Decreto 197/1973", title := "Decreto n.º 197/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-03", refs := [] }
] }

/-- Decreto 200/1973: Decreto n.º 200/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03. -/
def a110119 : Act := { key := "Decreto 200/1973", title := "Decreto n.º 200/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1973-05-03", refs := [{ act := "DL 523/1972", art := "60", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1973-05-03", refs := [{ act := "DL 48557/1968", art := "3", sub := "n1", ctx := "" }, { act := "DL 48557/1968", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1973-05-03", refs := [] }
] }

/-- Decreto 201/1973: Decreto n.º 201/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03. -/
def a110120 : Act := { key := "Decreto 201/1973", title := "Decreto n.º 201/73 - Diário do Governo n.º 104/1973, Série I de 1973-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-03", refs := [{ act := "Decreto 201/1973", art := "2", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-03", refs := [] }
] }

/-- DL 202/1973: Decreto-Lei n.º 202/73 - Diário do Governo n.º 105/1973, Série I de 1973-05-04. -/
def a110121 : Act := { key := "DL 202/1973", title := "Decreto-Lei n.º 202/73 - Diário do Governo n.º 105/1973, Série I de 1973-05-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-04", refs := [{ act := "DL 202/1973", art := "1", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "6", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-04", refs := [{ act := "DL 202/1973", art := "6", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1973-05-04", refs := [{ act := "Lei 41/2013", art := "653", sub := "n5", ctx := "" }, { act := "Lei 41/2013", art := "658", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1973-05-04", refs := [{ act := "DL 202/1973", art := "46", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1973-05-04", refs := [{ act := "DL 202/1973", art := "47", sub := "a", ctx := "decreto" }, { act := "DL 202/1973", art := "47", sub := "d", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1973-05-04", refs := [{ act := "DL 202/1973", art := "46", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "141", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "167", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "197", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "198", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "400", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "516", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "614", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "616", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "679", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "721", status := .inForce, vigor := "1973-05-04", refs := [{ act := "DL 202/1973", art := "713", sub := "d", ctx := "decreto" }, { act := "DL 202/1973", art := "713", sub := "e", ctx := "decreto" }, { act := "DL 202/1973", art := "713", sub := "f", ctx := "decreto" }, { act := "DL 202/1973", art := "713", sub := "i", ctx := "decreto" }, { act := "DL 202/1973", art := "713", sub := "j", ctx := "decreto" }, { act := "DL 202/1973", art := "713", sub := "m", ctx := "decreto" }, { act := "DL 202/1973", art := "713", sub := "p", ctx := "decreto" }] },
    { ctx := "decreto", label := "723", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-05-04", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-05-04", refs := [{ act := "DL 202/1973", art := "11", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "20", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "3", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "5", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "2", sub := "", ctx := "decreto" }, { act := "DL 202/1973", art := "29", sub := "n1", ctx := "decreto" }, { act := "DL 202/1973", art := "6", sub := "n4", ctx := "decreto" }, { act := "DL 202/1973", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 202/1973", art := "10", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 203/1973: Decreto n.º 203/73 - Diário do Governo n.º 105/1973, Série I de 1973-05-04. -/
def a110122 : Act := { key := "Decreto 203/1973", title := "Decreto n.º 203/73 - Diário do Governo n.º 105/1973, Série I de 1973-05-04.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-04", refs := [] }
] }

/-- Decreto 204/1973: Decreto n.º 204/73 - Diário do Governo n.º 106/1973, Série I de 1973-05-05. -/
def a110124 : Act := { key := "Decreto 204/1973", title := "Decreto n.º 204/73 - Diário do Governo n.º 106/1973, Série I de 1973-05-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-05", refs := [] }
] }

/-- Decreto 205/1973: Decreto n.º 205/73 - Diário do Governo n.º 106/1973, Série I de 1973-05-05. -/
def a110126 : Act := { key := "Decreto 205/1973", title := "Decreto n.º 205/73 - Diário do Governo n.º 106/1973, Série I de 1973-05-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-05", refs := [{ act := "DL 47344/1966", art := "747", sub := "n1/a", ctx := "" }, { act := "DL 47344/1966", art := "748", sub := "a", ctx := "" }] }
] }

/-- Decreto 206/1973: Decreto n.º 206/73 - Diário do Governo n.º 106/1973, Série I de 1973-05-05. -/
def a110127 : Act := { key := "Decreto 206/1973", title := "Decreto n.º 206/73 - Diário do Governo n.º 106/1973, Série I de 1973-05-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-05", refs := [{ act := "DL 132/1970", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-05", refs := [{ act := "DL 132/1970", art := "11", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "71", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "14", sub := "n2", ctx := "decreto" }, { act := "Decreto 206/1973", art := "14", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-05-05", refs := [{ act := "DL 33/1973", art := "10", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "34", sub := "n2", ctx := "decreto" }, { act := "Decreto 206/1973", art := "14", sub := "", ctx := "decreto" }, { act := "Decreto 206/1973", art := "15", sub := "", ctx := "decreto" }, { act := "Decreto 206/1973", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1973-05-05", refs := [{ act := "DL 49410/1969", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "38", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "50", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1973-05-05", refs := [{ act := "DL 132/1970", art := "55", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "113", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "114", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "114", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "120", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "121", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "122", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "123", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "124", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "125", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "126", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "127", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "128", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "129", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "130", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "131", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "132", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "133", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "134", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "150", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "135", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "136", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "137", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "138", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "139", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "140", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "141", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "142", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "143", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "144", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "145", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "146", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "147", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "148", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "149", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "150", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "151", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "152", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "140", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "153", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "154", status := .inForce, vigor := "1973-05-05", refs := [{ act := "Decreto 206/1973", art := "132", sub := "n3", ctx := "decreto" }, { act := "Decreto 206/1973", art := "150", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "155", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "156", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "157", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "158", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "159", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "160", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "161", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "162", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "163", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "164", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "165", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "166", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "167", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "168", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "169", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "170", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "171", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "172", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "173", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "174", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "175", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "176", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "177", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "178", status := .inForce, vigor := "1973-05-05", refs := [] },
    { ctx := "decreto", label := "179", status := .inForce, vigor := "1973-05-05", refs := [] }
] }

/-- Decreto 207/1973: Decreto n.º 207/73 - Diário do Governo n.º 107/1973, Série I de 1973-05-07. -/
def a110131 : Act := { key := "Decreto 207/1973", title := "Decreto n.º 207/73 - Diário do Governo n.º 107/1973, Série I de 1973-05-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-07", refs := [] }
] }

/-- Decreto 208/1973: Decreto n.º 208/73 - Diário do Governo n.º 108/1973, Série I de 1973-05-08. -/
def a110135 : Act := { key := "Decreto 208/1973", title := "Decreto n.º 208/73 - Diário do Governo n.º 108/1973, Série I de 1973-05-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-08", refs := [] }
] }

/-- DL 210/1973: Decreto-Lei n.º 210/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09. -/
def a110145 : Act := { key := "DL 210/1973", title := "Decreto-Lei n.º 210/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 210/1973", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 210/1973", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 210/1973", art := "1", sub := "", ctx := "decreto" }, { act := "DL 210/1973", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 210/1973", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 498/1972", art := "78", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 498/1972", art := "122", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 498/1972", art := "59", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 210/1973", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 210/1973", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-09", refs := [] }
] }

/-- Decreto 213/1973: Decreto n.º 213/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09. -/
def a110146 : Act := { key := "Decreto 213/1973", title := "Decreto n.º 213/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-09", refs := [] }
] }

/-- Decreto 214/1973: Decreto n.º 214/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09. -/
def a110148 : Act := { key := "Decreto 214/1973", title := "Decreto n.º 214/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-09", refs := [{ act := "Decreto 214/1973", art := "2", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 573/1972", art := "19", sub := "a", ctx := "" }, { act := "DL 573/1972", art := "19", sub := "e", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 583/1972", art := "8", sub := "f", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-09", refs := [{ act := "DL 587/1972", art := "2", sub := "n1/a", ctx := "" }, { act := "DL 587/1972", art := "2", sub := "n1/b", ctx := "" }, { act := "DL 587/1972", art := "2", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-09", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-09", refs := [] }
] }

/-- DL 209/1973: Decreto-Lei n.º 209/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09. -/
def a110149 : Act := { key := "DL 209/1973", title := "Decreto-Lei n.º 209/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-09", refs := [] }
] }

/-- DL 211/1973: Decreto-Lei n.º 211/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09. -/
def a110150 : Act := { key := "DL 211/1973", title := "Decreto-Lei n.º 211/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-09", refs := [] }
] }

/-- DL 212/1973: Decreto-Lei n.º 212/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09. -/
def a110153 : Act := { key := "DL 212/1973", title := "Decreto-Lei n.º 212/73 - Diário do Governo n.º 109/1973, Série I de 1973-05-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-09", refs := [] }
] }

/-- Decreto 215/1973: Decreto n.º 215/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10. -/
def a110157 : Act := { key := "Decreto 215/1973", title := "Decreto n.º 215/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-10", refs := [] }
] }

/-- Decreto 216/1973: Decreto n.º 216/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10. -/
def a110160 : Act := { key := "Decreto 216/1973", title := "Decreto n.º 216/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "578", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "308", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "535", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "536", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "257", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-10", refs := [{ act := "Decreto 216/1973", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 216/1973", art := "165", sub := "", ctx := "decreto" }, { act := "Decreto 216/1973", art := "189", sub := "", ctx := "decreto" }, { act := "Decreto 216/1973", art := "197", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-10", refs := [{ act := "Decreto 216/1973", art := "578", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-10", refs := [] }
] }

/-- DL 217/1973: Decreto-Lei n.º 217/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10. -/
def a110161 : Act := { key := "DL 217/1973", title := "Decreto-Lei n.º 217/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-10", refs := [{ act := "DL 217/1973", art := "56", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 328/1973: Portaria n.º 328/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10. -/
def a110163 : Act := { key := "Portaria 328/1973", title := "Portaria n.º 328/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-10", refs := [{ act := "Portaria 328/1973", art := "46", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1973-05-10", refs := [{ act := "Portaria 328/1973", art := "3", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1973-05-10", refs := [{ act := "Portaria 328/1973", art := "56", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1973-05-10", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1973-05-10", refs := [] }
] }

/-- Portaria 329/1973: Portaria n.º 329/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10. -/
def a110164 : Act := { key := "Portaria 329/1973", title := "Portaria n.º 329/73 - Diário do Governo n.º 110/1973, Série I de 1973-05-10.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-10", refs := [] }
] }

/-- DL 223/1973: Decreto-Lei n.º 223/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11. -/
def a110165 : Act := { key := "DL 223/1973", title := "Decreto-Lei n.º 223/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 201/1972", art := "22", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 408/1971", art := "28", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 201/1972", art := "35", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 223/1973", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 201/1972", art := "39", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 223/1973", art := "17", sub := "n1", ctx := "" }] }
] }

/-- DL 218/1973: Decreto-Lei n.º 218/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11. -/
def a110167 : Act := { key := "DL 218/1973", title := "Decreto-Lei n.º 218/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 48234/1968", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 48894/1969", art := "2", sub := "", ctx := "" }, { act := "DL 48894/1969", art := "4", sub := "", ctx := "" }, { act := "DL 48368/1968", art := "3", sub := "n1/b", ctx := "" }] }
] }

/-- DL 219/1973: Decreto-Lei n.º 219/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11. -/
def a110168 : Act := { key := "DL 219/1973", title := "Decreto-Lei n.º 219/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "842", status := .inForce, vigor := "1973-05-11", refs := [] }
] }

/-- DL 220/1973: Decreto-Lei n.º 220/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11. -/
def a110169 : Act := { key := "DL 220/1973", title := "Decreto-Lei n.º 220/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 48845/1969", art := "3", sub := "", ctx := "" }] }
] }

/-- DL 221/1973: Decreto-Lei n.º 221/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11. -/
def a110170 : Act := { key := "DL 221/1973", title := "Decreto-Lei n.º 221/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 576/1970", art := "15", sub := "", ctx := "" }, { act := "DL 576/1970", art := "17", sub := "b", ctx := "" }, { act := "DL 43453/1960", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 576/1970", art := "17", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 278/1971", art := "4", sub := "n3", ctx := "" }] }
] }

/-- DL 222/1973: Decreto-Lei n.º 222/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11. -/
def a110173 : Act := { key := "DL 222/1973", title := "Decreto-Lei n.º 222/73 - Diário do Governo n.º 111/1973, Série I de 1973-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-11", refs := [{ act := "DL 583/1972", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-11", refs := [] }
] }

/-- DL 228/1973: Decreto-Lei n.º 228/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12. -/
def a110177 : Act := { key := "DL 228/1973", title := "Decreto-Lei n.º 228/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 587/1972", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 8/1970", art := "7", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "23", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "14", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "27", sub := "", ctx := "decreto" }, { act := "DL 228/1973", art := "22", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 228/1973", art := "23", sub := "n3", ctx := "decreto" }, { act := "DL 228/1973", art := "23", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 587/1972", art := "2", sub := "n4", ctx := "" }, { act := "DL 228/1973", art := "20", sub := "", ctx := "" }] }
] }

/-- DL 224/1973: Decreto-Lei n.º 224/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12. -/
def a110178 : Act := { key := "DL 224/1973", title := "Decreto-Lei n.º 224/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-12", refs := [] }
] }

/-- DL 225/1973: Decreto-Lei n.º 225/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12. -/
def a110179 : Act := { key := "DL 225/1973", title := "Decreto-Lei n.º 225/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 225/1973", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 226/1973: Decreto-Lei n.º 226/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12. -/
def a110180 : Act := { key := "DL 226/1973", title := "Decreto-Lei n.º 226/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-12", refs := [{ act := "DL 49410/1969", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 47478/1966", art := "94", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-12", refs := [] }
] }

/-- Decreto 227/1973: Decreto n.º 227/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12. -/
def a110181 : Act := { key := "Decreto 227/1973", title := "Decreto n.º 227/73 - Diário do Governo n.º 112/1973, Série I de 1973-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 46822/1965", art := "4", sub := "n2", ctx := "" }, { act := "Decreto 227/1973", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 227/1973", art := "4", sub := "n1", ctx := "decreto" }, { act := "Decreto 227/1973", art := "23", sub := "d", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "17", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "69", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "66", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "40", sub := "n3", ctx := "decreto" }, { act := "Decreto 227/1973", art := "40", sub := "n4", ctx := "decreto" }, { act := "Decreto 227/1973", art := "21", sub := "n1", ctx := "decreto" }, { act := "Decreto 227/1973", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "69", sub := "n5/b", ctx := "decreto" }, { act := "Decreto 227/1973", art := "71", sub := "n2/b", ctx := "decreto" }, { act := "Decreto 227/1973", art := "69", sub := "n5/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "31", sub := "n2", ctx := "" }, { act := "Decreto 227/1973", art := "31", sub := "n3", ctx := "" }, { act := "Decreto 227/1973", art := "32", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-12", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1973-05-12", refs := [{ act := "Decreto 227/1973", art := "78", sub := "", ctx := "decreto" }, { act := "Decreto 227/1973", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto 227/1973", art := "20", sub := "", ctx := "decreto" }, { act := "Decreto 227/1973", art := "22", sub := "", ctx := "decreto" }] }
] }

/-- DL 230/1973: Decreto-Lei n.º 230/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14. -/
def a110182 : Act := { key := "DL 230/1973", title := "Decreto-Lei n.º 230/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1973-05-14", refs := [] }
] }

/-- Decreto 229/1973: Decreto n.º 229/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14. -/
def a110185 : Act := { key := "Decreto 229/1973", title := "Decreto n.º 229/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "549", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "550", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "551", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "553", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "554", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "555", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "556", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "558", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-14", refs := [{ act := "Decreto 229/1973", art := "206", sub := "", ctx := "decreto" }] }
] }

/-- DL 231/1973: Decreto-Lei n.º 231/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14. -/
def a110187 : Act := { key := "DL 231/1973", title := "Decreto-Lei n.º 231/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-14", refs := [{ act := "DL 43295/1960", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-14", refs := [] }
] }

/-- DL 232/1973: Decreto-Lei n.º 232/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14. -/
def a110188 : Act := { key := "DL 232/1973", title := "Decreto-Lei n.º 232/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-14", refs := [{ act := "DL 48193/1968", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-14", refs := [] }
] }

/-- DL 233/1973: Decreto-Lei n.º 233/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14. -/
def a110189 : Act := { key := "DL 233/1973", title := "Decreto-Lei n.º 233/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-14", refs := [{ act := "DL 233/1973", art := "1", sub := "", ctx := "decreto" }, { act := "DL 233/1973", art := "2", sub := "", ctx := "decreto" }, { act := "DL 233/1973", art := "4", sub := "n3", ctx := "decreto" }] }
] }

/-- DL 234/1973: Decreto-Lei n.º 234/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14. -/
def a110190 : Act := { key := "DL 234/1973", title := "Decreto-Lei n.º 234/73 - Diário do Governo n.º 113/1973, Série I de 1973-05-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-14", refs := [{ act := "DL 49169/1969", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-14", refs := [] }
] }

/-- Decreto 235/1973: Decreto n.º 235/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15. -/
def a110193 : Act := { key := "Decreto 235/1973", title := "Decreto n.º 235/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-15", refs := [] }
] }

/-- DL 236/1973: Decreto-Lei n.º 236/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15. -/
def a110195 : Act := { key := "DL 236/1973", title := "Decreto-Lei n.º 236/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-15", refs := [{ act := "DL 236/1973", art := "558", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-15", refs := [{ act := "DL 236/1973", art := "209", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-15", refs := [{ act := "DL 236/1973", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 237/1973: Decreto-Lei n.º 237/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15. -/
def a110196 : Act := { key := "DL 237/1973", title := "Decreto-Lei n.º 237/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-15", refs := [] }
] }

/-- DL 238/1973: Decreto-Lei n.º 238/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15. -/
def a110198 : Act := { key := "DL 238/1973", title := "Decreto-Lei n.º 238/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-15", refs := [] }
] }

/-- Portaria 335/1973: Portaria n.º 335/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15. -/
def a110199 : Act := { key := "Portaria 335/1973", title := "Portaria n.º 335/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15.", articles := [
    { ctx := "decreto", label := "266", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "290", status := .inForce, vigor := "1973-05-15", refs := [] }
] }

/-- DL 239/1973: Decreto-Lei n.º 239/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15. -/
def a110200 : Act := { key := "DL 239/1973", title := "Decreto-Lei n.º 239/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-15", refs := [{ act := "DL 45180/1963", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-15", refs := [] }
] }

/-- DL 240/1973: Decreto-Lei n.º 240/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15. -/
def a110204 : Act := { key := "DL 240/1973", title := "Decreto-Lei n.º 240/73 - Diário do Governo n.º 114/1973, Série I de 1973-05-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-15", refs := [] }
] }

/-- Decreto 243/1973: Decreto n.º 243/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16. -/
def a110207 : Act := { key := "Decreto 243/1973", title := "Decreto n.º 243/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-16", refs := [{ act := "DL 413/1971", art := "79", sub := "", ctx := "" }, { act := "DL 413/1971", art := "85", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-16", refs := [] }
] }

/-- Decreto 241/1973: Decreto n.º 241/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16. -/
def a110210 : Act := { key := "Decreto 241/1973", title := "Decreto n.º 241/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-16", refs := [{ act := "Decreto 241/1973", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-16", refs := [{ act := "Decreto 241/1973", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 241/1973", art := "3", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 242/1973: Decreto n.º 242/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16. -/
def a110211 : Act := { key := "Decreto 242/1973", title := "Decreto n.º 242/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-16", refs := [] }
] }

/-- Portaria 341/1973: Portaria n.º 341/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16. -/
def a110214 : Act := { key := "Portaria 341/1973", title := "Portaria n.º 341/73 - Diário do Governo n.º 115/1973, Série I de 1973-05-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-16", refs := [{ act := "Portaria 341/1973", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-16", refs := [{ act := "Portaria 341/1973", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1973-05-16", refs := [{ act := "Portaria 341/1973", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1973-05-16", refs := [{ act := "Portaria 341/1973", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1973-05-16", refs := [{ act := "Portaria 341/1973", art := "4", sub := "n4", ctx := "decreto" }, { act := "Portaria 341/1973", art := "4", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1973-05-16", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1973-05-16", refs := [] }
] }

/-- DL 248/1973: Decreto-Lei n.º 248/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17. -/
def a110218 : Act := { key := "DL 248/1973", title := "Decreto-Lei n.º 248/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-17", refs := [] }
] }

/-- DL 246/1973: Decreto-Lei n.º 246/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17. -/
def a110219 : Act := { key := "DL 246/1973", title := "Decreto-Lei n.º 246/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-17", refs := [] }
] }

/-- DL 249/1973: Decreto-Lei n.º 249/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17. -/
def a110220 : Act := { key := "DL 249/1973", title := "Decreto-Lei n.º 249/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1973-05-17", refs := [] }
] }

/-- Decreto 244/1973: Decreto n.º 244/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17. -/
def a110224 : Act := { key := "Decreto 244/1973", title := "Decreto n.º 244/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1973-05-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1973-05-17", refs := [] }
] }

/-- Decreto 245/1973: Decreto n.º 245/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17. -/
def a110225 : Act := { key := "Decreto 245/1973", title := "Decreto n.º 245/73 - Diário do Governo n.º 116/1973, Série I de 1973-05-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1973-05-17", refs := [] }
] }

end PtLaw.Acts