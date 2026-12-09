import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 85/1971: Portaria n.º 85/71 - Diário do Governo n.º 37/1971, Série I de 1971-02-13. -/
def a104802 : Act := { key := "Portaria 85/1971", title := "Portaria n.º 85/71 - Diário do Governo n.º 37/1971, Série I de 1971-02-13.", articles := [
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1971-02-13", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1971-02-13", refs := [] }
] }

/-- Decreto 36/1971: Decreto n.º 36/71 - Diário do Governo n.º 38/1971, Série I de 1971-02-15. -/
def a104809 : Act := { key := "Decreto 36/1971", title := "Decreto n.º 36/71 - Diário do Governo n.º 38/1971, Série I de 1971-02-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-02-15", refs := [] }
] }

/-- Portaria 91/1971: Portaria n.º 91/71 - Diário do Governo n.º 38/1971, Série I de 1971-02-15. -/
def a104811 : Act := { key := "Portaria 91/1971", title := "Portaria n.º 91/71 - Diário do Governo n.º 38/1971, Série I de 1971-02-15.", articles := [
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "168", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "5-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "5-B", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "9-A", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "5-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "142", sub := "n6/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "21-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "5-B", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "31-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "36-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "50-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "53-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "53-B", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "53-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "59", sub := "", ctx := "decreto" }, { act := "Portaria 91/1971", art := "134", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "59-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "44", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "74", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "82-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "74", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "90-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "123", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "124", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "125-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "127-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "129", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "53-A", sub := "", ctx := "decreto" }, { act := "Portaria 91/1971", art := "53-B", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "130-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "131-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "134", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "58", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "136", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "137-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "138", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "140-A", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "141-A", status := .inForce, vigor := "1971-02-15", refs := [] },
    { ctx := "decreto", label := "142", status := .inForce, vigor := "1971-02-15", refs := [{ act := "Portaria 91/1971", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "145", status := .inForce, vigor := "1971-02-15", refs := [] }
] }

/-- Decreto 39/1971: Decreto n.º 39/71 - Diário do Governo n.º 40/1971, Série I de 1971-02-17. -/
def a104824 : Act := { key := "Decreto 39/1971", title := "Decreto n.º 39/71 - Diário do Governo n.º 40/1971, Série I de 1971-02-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-17", refs := [{ act := "Decreto 39/1971", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-17", refs := [{ act := "Decreto 39/1971", art := "1", sub := "b", ctx := "decreto" }, { act := "DL 45986/1964", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-02-17", refs := [{ act := "Decreto 39/1971", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 39/1971", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-02-17", refs := [{ act := "Decreto 39/1971", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 39/1971", art := "3", sub := "n2", ctx := "decreto" }] }
] }

/-- Decreto 37/1971: Decreto n.º 37/71 - Diário do Governo n.º 40/1971, Série I de 1971-02-17. -/
def a104825 : Act := { key := "Decreto 37/1971", title := "Decreto n.º 37/71 - Diário do Governo n.º 40/1971, Série I de 1971-02-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-17", refs := [{ act := "DL 49478/1969", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-17", refs := [] }
] }

/-- Decreto 38/1971: Decreto n.º 38/71 - Diário do Governo n.º 40/1971, Série I de 1971-02-17. -/
def a104826 : Act := { key := "Decreto 38/1971", title := "Decreto n.º 38/71 - Diário do Governo n.º 40/1971, Série I de 1971-02-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-02-17", refs := [] }
] }

/-- Portaria 98/1971: Portaria n.º 98/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18. -/
def a104833 : Act := { key := "Portaria 98/1971", title := "Portaria n.º 98/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-18", refs := [{ act := "Portaria 98/1971", art := "3", sub := "n1", ctx := "decreto" }, { act := "Portaria 98/1971", art := "3", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-18", refs := [{ act := "Portaria 98/1971", art := "5", sub := "n2", ctx := "decreto" }, { act := "Portaria 98/1971", art := "5", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-18", refs := [{ act := "Portaria 98/1971", art := "6", sub := "n3", ctx := "decreto" }, { act := "Portaria 98/1971", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-02-18", refs := [] }
] }

/-- DL 40/1971: Decreto-Lei n.º 40/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18. -/
def a104835 : Act := { key := "DL 40/1971", title := "Decreto-Lei n.º 40/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-18", refs := [{ act := "DL 40/1971", art := "3", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 41/1971: Decreto n.º 41/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18. -/
def a104838 : Act := { key := "Decreto 41/1971", title := "Decreto n.º 41/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-18", refs := [] }
] }

/-- Decreto 42/1971: Decreto n.º 42/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18. -/
def a104839 : Act := { key := "Decreto 42/1971", title := "Decreto n.º 42/71 - Diário do Governo n.º 41/1971, Série I de 1971-02-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-18", refs := [{ act := "Decreto 42/1971", art := "6", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-02-18", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-02-18", refs := [] }
] }

/-- DL 43/1971: Decreto-Lei n.º 43/71 - Diário do Governo n.º 42/1971, Série I de 1971-02-19. -/
def a104846 : Act := { key := "DL 43/1971", title := "Decreto-Lei n.º 43/71 - Diário do Governo n.º 42/1971, Série I de 1971-02-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-19", refs := [{ act := "DL 43/1971", art := "13", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-19", refs := [{ act := "DL 43/1971", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-19", refs := [] }
] }

/-- DL 44/1971: Decreto-Lei n.º 44/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20. -/
def a104852 : Act := { key := "DL 44/1971", title := "Decreto-Lei n.º 44/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1971-02-20", refs := [] }
] }

/-- DL 45/1971: Decreto-Lei n.º 45/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20. -/
def a104853 : Act := { key := "DL 45/1971", title := "Decreto-Lei n.º 45/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-02-20", refs := [] }
] }

/-- DL 46/1971: Decreto-Lei n.º 46/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20. -/
def a104855 : Act := { key := "DL 46/1971", title := "Decreto-Lei n.º 46/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-20", refs := [] }
] }

/-- DL 47/1971: Decreto-Lei n.º 47/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20. -/
def a104857 : Act := { key := "DL 47/1971", title := "Decreto-Lei n.º 47/71 - Diário do Governo n.º 43/1971, Série I de 1971-02-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-02-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-20", refs := [] }
] }

/-- DL 48/1971: Decreto-Lei n.º 48/71 - Diário do Governo n.º 44/1971, Série I de 1971-02-22. -/
def a104860 : Act := { key := "DL 48/1971", title := "Decreto-Lei n.º 48/71 - Diário do Governo n.º 44/1971, Série I de 1971-02-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "182", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "214", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "215", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "216", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "217", status := .inForce, vigor := "1971-02-22", refs := [{ act := "DL 48/1971", art := "216", sub := "", ctx := "decreto" }, { act := "DL 48/1971", art := "219", sub := "", ctx := "decreto" }, { act := "DL 48/1971", art := "220", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "218", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "219", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "220", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "223", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "224", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "359", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "360", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "460", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "530", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "674", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "706", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "711", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "712", status := .inForce, vigor := "1971-02-22", refs := [{ act := "DL 48/1971", art := "706", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "756", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-22", refs := [] }
] }

/-- DL 49/1971: Decreto-Lei n.º 49/71 - Diário do Governo n.º 45/1971, Série I de 1971-02-23. -/
def a104862 : Act := { key := "DL 49/1971", title := "Decreto-Lei n.º 49/71 - Diário do Governo n.º 45/1971, Série I de 1971-02-23.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1971-02-23", refs := [] }
] }

/-- Decreto lei 50/1971: DECRETO LEI n.º 50/71 - DIARIO DO GOVERNO - 1.ª SERIE, Nº 45, de 23.02.1971, Pág. 222 -/
def a104864 : Act := { key := "Decreto lei 50/1971", title := "DECRETO LEI n.º 50/71 - DIARIO DO GOVERNO - 1.ª SERIE, Nº 45, de 23.02.1971, Pág. 222", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-23", refs := [] }
] }

/-- Decreto 50/1971: Decreto n.º 50/71 - Diário do Governo n.º 45/1971, Série I de 1971-02-23. -/
def a104867 : Act := { key := "Decreto 50/1971", title := "Decreto n.º 50/71 - Diário do Governo n.º 45/1971, Série I de 1971-02-23.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-02-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-23", refs := [] }
] }

/-- DL 51/1971: Decreto-Lei n.º 51/71 - Diário do Governo n.º 46/1971, Série I de 1971-02-24. -/
def a104868 : Act := { key := "DL 51/1971", title := "Decreto-Lei n.º 51/71 - Diário do Governo n.º 46/1971, Série I de 1971-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-24", refs := [{ act := "DL 51/1971", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-02-24", refs := [{ act := "DL 51/1971", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-02-24", refs := [{ act := "DL 48337/1968", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1971-02-24", refs := [] }
] }

/-- DL 52/1971: Decreto-Lei n.º 52/71 - Diário do Governo n.º 46/1971, Série I de 1971-02-24. -/
def a104869 : Act := { key := "DL 52/1971", title := "Decreto-Lei n.º 52/71 - Diário do Governo n.º 46/1971, Série I de 1971-02-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-24", refs := [] }
] }

/-- DL 53/1971: Decreto-Lei n.º 53/71 - Diário do Governo n.º 46/1971, Série I de 1971-02-24. -/
def a104872 : Act := { key := "DL 53/1971", title := "Decreto-Lei n.º 53/71 - Diário do Governo n.º 46/1971, Série I de 1971-02-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-02-24", refs := [] }
] }

/-- DL 54/1971: Decreto-Lei n.º 54/71 - Diário do Governo n.º 47/1971, Série I de 1971-02-25. -/
def a104876 : Act := { key := "DL 54/1971", title := "Decreto-Lei n.º 54/71 - Diário do Governo n.º 47/1971, Série I de 1971-02-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1971-02-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1971-02-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1971-02-25", refs := [] }
] }

/-- DL 55/1971: Decreto-Lei n.º 55/71 - Diário do Governo n.º 48/1971, Série I de 1971-02-26. -/
def a104879 : Act := { key := "DL 55/1971", title := "Decreto-Lei n.º 55/71 - Diário do Governo n.º 48/1971, Série I de 1971-02-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-02-26", refs := [{ act := "DL 55/1971", art := "4", sub := "", ctx := "decreto" }, { act := "DL 55/1971", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-02-26", refs := [{ act := "DL 43825/1961", art := "9", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-02-26", refs := [{ act := "DL 55/1971", art := "2", sub := "", ctx := "" }] }
] }

/-- Decreto 56/1971: Decreto n.º 56/71 - Diário do Governo n.º 48/1971, Série I de 1971-02-26. -/
def a104885 : Act := { key := "Decreto 56/1971", title := "Decreto n.º 56/71 - Diário do Governo n.º 48/1971, Série I de 1971-02-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-26", refs := [] }
] }

/-- Decreto 57/1971: Decreto n.º 57/71 - Diário do Governo n.º 48/1971, Série I de 1971-02-26. -/
def a104886 : Act := { key := "Decreto 57/1971", title := "Decreto n.º 57/71 - Diário do Governo n.º 48/1971, Série I de 1971-02-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-02-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-02-26", refs := [] }
] }

/-- Portaria 113/1971: Portaria n.º 113/71 - Diário do Governo n.º 49/1971, Série I de 1971-02-27. -/
def a104889 : Act := { key := "Portaria 113/1971", title := "Portaria n.º 113/71 - Diário do Governo n.º 49/1971, Série I de 1971-02-27.", articles := [
    { ctx := "decreto", label := "164", status := .revoked, vigor := "1971-02-27", refs := [] },
    { ctx := "decreto", label := "165", status := .revoked, vigor := "1971-02-27", refs := [] },
    { ctx := "decreto", label := "166", status := .revoked, vigor := "1971-02-27", refs := [] },
    { ctx := "decreto", label := "166-A", status := .revoked, vigor := "1971-02-27", refs := [] },
    { ctx := "decreto", label := "166-B", status := .revoked, vigor := "1971-02-27", refs := [] },
    { ctx := "decreto", label := "181", status := .revoked, vigor := "1971-02-27", refs := [] },
    { ctx := "decreto", label := "188", status := .revoked, vigor := "1971-02-27", refs := [] }
] }

/-- Portaria 114/1971: Portaria n.º 114/71 - Diário do Governo n.º 50/1971, Série I de 1971-03-01. -/
def a104892 : Act := { key := "Portaria 114/1971", title := "Portaria n.º 114/71 - Diário do Governo n.º 50/1971, Série I de 1971-03-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1971-03-01", refs := [] }
] }

/-- Decreto 58/1971: Decreto n.º 58/71 - Diário do Governo n.º 50/1971, Série I de 1971-03-01. -/
def a104893 : Act := { key := "Decreto 58/1971", title := "Decreto n.º 58/71 - Diário do Governo n.º 50/1971, Série I de 1971-03-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "319", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "320", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-01", refs := [{ act := "Decreto 49073/1969", art := "125", sub := "", ctx := "" }, { act := "Decreto 58/1971", art := "125", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-03-01", refs := [{ act := "Decreto 58/1971", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 58/1971", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1971-03-01", refs := [{ act := "Decreto 46982/1966", art := "163", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1971-03-01", refs := [{ act := "Decreto 58/1971", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1971-03-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1971-03-01", refs := [{ act := "Decreto 6/1970", art := "5", sub := "", ctx := "" }] }
] }

/-- Decreto 59/1971: Decreto n.º 59/71 - Diário do Governo n.º 51/1971, Série I de 1971-03-02. -/
def a104894 : Act := { key := "Decreto 59/1971", title := "Decreto n.º 59/71 - Diário do Governo n.º 51/1971, Série I de 1971-03-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "89", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "98", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "101", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "102", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "114", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "96", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "74", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "101", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "112", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "111", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "107", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "207", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "116", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "116", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "109", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "90", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "91", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "207", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "208", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "209", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "113", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "103", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "114", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "112", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "98", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "120", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "121", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "207", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "111", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "124", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "125", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "126", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "127", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "130", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "131", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "132", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "135", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "136", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "145", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "137", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "148", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "138", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "139", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "98", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "140", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "81", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "141", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "142", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "143", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "144", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "136", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "146", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "147", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "148", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "145", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "149", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "151", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "152", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "153", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "154", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "155", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "156", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "157", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "162", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "164", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "166", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "167", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "168", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "169", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "173", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "174", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "179", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "175", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "178", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "179", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "180", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "182", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "185", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "186", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "187", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "188", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "192", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "193", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "124", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "125", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "194", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "195", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "196", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "197", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "150", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "162", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "187", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "189", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "151", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "207", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "103", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "208", status := .inForce, vigor := "1971-03-02", refs := [{ act := "DL 45331/1963", art := "17", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "209", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "94", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "97", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "210", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "211", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "20", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "27", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "127", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "212", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "46", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "130", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "139", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "213", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "214", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "215", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "216", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "178", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "217", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "188", sub := "a", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "g", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "h", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "d", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "e", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "f", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "i", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "j", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "l", ctx := "decreto" }, { act := "Decreto 59/1971", art := "188", sub := "m", ctx := "decreto" }] },
    { ctx := "decreto", label := "218", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "47", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "48", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "183", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "187", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "211", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "217", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "213", sub := "a", ctx := "decreto" }, { act := "Decreto 59/1971", art := "213", sub := "c", ctx := "decreto" }, { act := "Decreto 59/1971", art := "215", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "219", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "208", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "210", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "211", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "220", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "221", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "222", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-02", refs := [{ act := "Decreto 59/1971", art := "96", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "95", sub := "", ctx := "decreto" }, { act := "Decreto 59/1971", art := "112", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-02", refs := [] }
] }

/-- Portaria 116/1971: Portaria n.º 116/71 - Diário do Governo n.º 51/1971, Série I de 1971-03-02. -/
def a104895 : Act := { key := "Portaria 116/1971", title := "Portaria n.º 116/71 - Diário do Governo n.º 51/1971, Série I de 1971-03-02.", articles := [
    { ctx := "decreto", label := "135", status := .revoked, vigor := "1971-03-02", refs := [] }
] }

/-- Decreto 62/1971: Decreto n.º 62/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03. -/
def a104900 : Act := { key := "Decreto 62/1971", title := "Decreto n.º 62/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 62/1971", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 62/1971", art := "1", sub := "b", ctx := "decreto" }, { act := "Decreto 62/1971", art := "2", sub := "d", ctx := "decreto" }, { act := "Decreto 62/1971", art := "2", sub := "e", ctx := "decreto" }, { act := "Decreto 62/1971", art := "2", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 62/1971", art := "1", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 45986/1964", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 62/1971", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 62/1971", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 62/1971", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 62/1971", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 62/1971", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 62/1971", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 62/1971", art := "5", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 60/1971: Decreto n.º 60/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03. -/
def a104903 : Act := { key := "Decreto 60/1971", title := "Decreto n.º 60/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1971-03-03", refs := [] }
] }

/-- Decreto 61/1971: Decreto n.º 61/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03. -/
def a104904 : Act := { key := "Decreto 61/1971", title := "Decreto n.º 61/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-03", refs := [] }
] }

/-- DL 63/1971: Decreto-Lei n.º 63/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03. -/
def a104906 : Act := { key := "DL 63/1971", title := "Decreto-Lei n.º 63/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "2", sub := "", ctx := "decreto" }, { act := "DL 63/1971", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "2", sub := "", ctx := "decreto" }, { act := "DL 63/1971", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "2", sub := "", ctx := "decreto" }, { act := "DL 63/1971", art := "3", sub := "", ctx := "decreto" }, { act := "DL 63/1971", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "2", sub := "", ctx := "decreto" }, { act := "DL 63/1971", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-03-03", refs := [{ act := "DL 63/1971", art := "5", sub := "", ctx := "decreto" }, { act := "DL 63/1971", art := "8", sub := "", ctx := "decreto" }, { act := "DL 63/1971", art := "11", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 64/1971: Decreto n.º 64/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03. -/
def a104907 : Act := { key := "Decreto 64/1971", title := "Decreto n.º 64/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-03", refs := [] }
] }

/-- Decreto 65/1971: Decreto n.º 65/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03. -/
def a104908 : Act := { key := "Decreto 65/1971", title := "Decreto n.º 65/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "20-O", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 65/1971", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 65/1971", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 65/1971", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 65/1971", art := "13", sub := "", ctx := "decreto" }, { act := "DL 78/1987", art := "153", sub := "", ctx := "" }, { act := "DL 78/1987", art := "154", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 65/1971", art := "30", sub := "", ctx := "" }, { act := "Decreto 65/1971", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1971-03-03", refs := [{ act := "Decreto 65/1971", art := "30", sub := "", ctx := "" }, { act := "Decreto 65/1971", art := "38", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1971-03-03", refs := [] }
] }

/-- Decreto 66/1971: Decreto n.º 66/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03. -/
def a104909 : Act := { key := "Decreto 66/1971", title := "Decreto n.º 66/71 - Diário do Governo n.º 52/1971, Série I de 1971-03-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-03", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-03", refs := [] }
] }

/-- Decreto 67/1971: Decreto n.º 67/71 - Diário do Governo n.º 53/1971, Série I de 1971-03-04. -/
def a104912 : Act := { key := "Decreto 67/1971", title := "Decreto n.º 67/71 - Diário do Governo n.º 53/1971, Série I de 1971-03-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-04", refs := [] }
] }

/-- Decreto 68/1971: Decreto n.º 68/71 - Diário do Governo n.º 53/1971, Série I de 1971-03-04. -/
def a104913 : Act := { key := "Decreto 68/1971", title := "Decreto n.º 68/71 - Diário do Governo n.º 53/1971, Série I de 1971-03-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-04", refs := [{ act := "Decreto 68/1971", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 69/1971: Decreto n.º 69/71 - Diário do Governo n.º 54/1971, Série I de 1971-03-05. -/
def a104916 : Act := { key := "Decreto 69/1971", title := "Decreto n.º 69/71 - Diário do Governo n.º 54/1971, Série I de 1971-03-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-05", refs := [] }
] }

/-- DL 70/1971: Decreto-Lei n.º 70/71 - Diário do Governo n.º 56/1971, Série I de 1971-03-08. -/
def a104925 : Act := { key := "DL 70/1971", title := "Decreto-Lei n.º 70/71 - Diário do Governo n.º 56/1971, Série I de 1971-03-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "25", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "7", sub := "n1", ctx := "decreto" }, { act := "DL 70/1971", art := "7", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "7", sub := "n1", ctx := "decreto" }, { act := "DL 70/1971", art := "7", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "7", sub := "n1", ctx := "decreto" }, { act := "DL 70/1971", art := "7", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "7", sub := "n1", ctx := "decreto" }, { act := "DL 70/1971", art := "7", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "6", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "22", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "16", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "18", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "19", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "14", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "19", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "15", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "16", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "10", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "11", sub := "", ctx := "decreto" }, { act := "DL 70/1971", art := "12", sub := "", ctx := "decreto" }, { act := "DL 46492/1965", art := "27", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1971-03-08", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "13", sub := "n2", ctx := "decreto" }, { act := "DL 70/1971", art := "22", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1971-03-08", refs := [{ act := "DL 70/1971", art := "19", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 71/1971: Decreto n.º 71/71 - Diário do Governo n.º 57/1971, Série I de 1971-03-09. -/
def a104929 : Act := { key := "Decreto 71/1971", title := "Decreto n.º 71/71 - Diário do Governo n.º 57/1971, Série I de 1971-03-09.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-09", refs := [{ act := "DL 44020/1961", art := "2", sub := "", ctx := "" }] }
] }

/-- Portaria 130/1971: Portaria n.º 130/71 - Diário do Governo n.º 59/1971, Série I de 1971-03-11. -/
def a104939 : Act := { key := "Portaria 130/1971", title := "Portaria n.º 130/71 - Diário do Governo n.º 59/1971, Série I de 1971-03-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-11", refs := [{ act := "Portaria 130/1971", art := "1", sub := "n2", ctx := "decreto" }, { act := "Portaria 130/1971", art := "9", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-11", refs := [{ act := "Portaria 130/1971", art := "2", sub := "", ctx := "decreto" }, { act := "Portaria 130/1971", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-11", refs := [{ act := "Portaria 130/1971", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-11", refs := [{ act := "Portaria 130/1971", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-03-11", refs := [{ act := "Portaria 130/1971", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 130/1971", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1971-03-11", refs := [] }
] }

/-- Portaria 131/1971: Portaria n.º 131/71 - Diário do Governo n.º 59/1971, Série I de 1971-03-11. -/
def a104940 : Act := { key := "Portaria 131/1971", title := "Portaria n.º 131/71 - Diário do Governo n.º 59/1971, Série I de 1971-03-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-11", refs := [] }
] }

/-- DL 72/1971: Decreto-Lei n.º 72/71 - Diário do Governo n.º 63/1971, Série I de 1971-03-16. -/
def a104957 : Act := { key := "DL 72/1971", title := "Decreto-Lei n.º 72/71 - Diário do Governo n.º 63/1971, Série I de 1971-03-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-16", refs := [] },
    { ctx := "decreto", label := "182", status := .inForce, vigor := "1971-03-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-16", refs := [{ act := "DL 72/1971", art := "285", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-16", refs := [] }
] }

/-- DL 74/1971: Decreto-Lei n.º 74/71 - Diário do Governo n.º 64/1971, Série I de 1971-03-17. -/
def a104962 : Act := { key := "DL 74/1971", title := "Decreto-Lei n.º 74/71 - Diário do Governo n.º 64/1971, Série I de 1971-03-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 49399/1969", art := "2", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "38", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "2", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "5", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "5", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "5", sub := "n5", ctx := "decreto" }, { act := "DL 74/1971", art := "5", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "20", sub := "", ctx := "decreto" }, { act := "DL 48/1995", art := "186", sub := "", ctx := "" }, { act := "DL 48/1995", art := "188", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 48/1995", art := "188", sub := "", ctx := "" }, { act := "DL 48/1995", art := "242", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 49399/1969", art := "50", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 74/1971", art := "34", sub := "", ctx := "" }, { act := "DL 49399/1969", art := "34", sub := "", ctx := "" }, { act := "Decreto 61/1970", art := "195", sub := "", ctx := "" }, { act := "DL 74/1971", art := "37", sub := "", ctx := "" }] }
] }

/-- DL 73/1971: Decreto-Lei n.º 73/71 - Diário do Governo n.º 64/1971, Série I de 1971-03-17. -/
def a104964 : Act := { key := "DL 73/1971", title := "Decreto-Lei n.º 73/71 - Diário do Governo n.º 64/1971, Série I de 1971-03-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-17", refs := [{ act := "DL 73/1971", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-17", refs := [] }
] }

/-- Portaria 144/1971: Portaria n.º 144/71 - Diário do Governo n.º 64/1971, Série I de 1971-03-17. -/
def a104965 : Act := { key := "Portaria 144/1971", title := "Portaria n.º 144/71 - Diário do Governo n.º 64/1971, Série I de 1971-03-17.", articles := [
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-17", refs := [] }
] }

/-- DL 75/1971: Decreto-Lei n.º 75/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18. -/
def a104971 : Act := { key := "DL 75/1971", title := "Decreto-Lei n.º 75/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-18", refs := [{ act := "DL 75/1971", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 76/1971: Decreto-Lei n.º 76/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18. -/
def a104972 : Act := { key := "DL 76/1971", title := "Decreto-Lei n.º 76/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-18", refs := [] }
] }

/-- DL 77/1971: Decreto-Lei n.º 77/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18. -/
def a104973 : Act := { key := "DL 77/1971", title := "Decreto-Lei n.º 77/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-18", refs := [{ act := "DL 386/1970", art := "1", sub := "", ctx := "" }, { act := "DL 386/1970", art := "3", sub := "", ctx := "" }, { act := "DL 386/1970", art := "6", sub := "", ctx := "" }, { act := "DL 386/1970", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-18", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-18", refs := [] }
] }

/-- DL 78/1971: Decreto-Lei n.º 78/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18. -/
def a104974 : Act := { key := "DL 78/1971", title := "Decreto-Lei n.º 78/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-18", refs := [{ act := "DL 47537/1967", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-18", refs := [{ act := "DL 78/1971", art := "287", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-18", refs := [] }
] }

/-- DL 79/1971: Decreto-Lei n.º 79/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18. -/
def a104975 : Act := { key := "DL 79/1971", title := "Decreto-Lei n.º 79/71 - Diário do Governo n.º 65/1971, Série I de 1971-03-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-18", refs := [] }
] }

/-- DL 80/1971: Decreto-Lei n.º 80/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19. -/
def a104982 : Act := { key := "DL 80/1971", title := "Decreto-Lei n.º 80/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-19", refs := [{ act := "DL 80/1971", art := "340", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-19", refs := [{ act := "DL 80/1971", art := "192-A", sub := "", ctx := "decreto" }, { act := "DL 80/1971", art := "47", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-19", refs := [{ act := "DL 80/1971", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-19", refs := [] }
] }

/-- DL 81/1971: Decreto-Lei n.º 81/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19. -/
def a104983 : Act := { key := "DL 81/1971", title := "Decreto-Lei n.º 81/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-19", refs := [] }
] }

/-- Decreto 82/1971: Decreto n.º 82/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19. -/
def a104984 : Act := { key := "Decreto 82/1971", title := "Decreto n.º 82/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1971-03-19", refs := [{ act := "DL 49414/1969", art := "1", sub := "n2", ctx := "" }, { act := "DL 49414/1969", art := "1", sub := "n1", ctx := "" }] }
] }

/-- DL 83/1971: Decreto-Lei n.º 83/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19. -/
def a104986 : Act := { key := "DL 83/1971", title := "Decreto-Lei n.º 83/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-19", refs := [] }
] }

/-- DL 84/1971: Decreto-Lei n.º 84/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19. -/
def a104988 : Act := { key := "DL 84/1971", title := "Decreto-Lei n.º 84/71 - Diário do Governo n.º 66/1971, Série I de 1971-03-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-19", refs := [{ act := "DL 48357/1968", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1971-03-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1971-03-19", refs := [] }
] }

/-- DL 88/1971: Decreto-Lei n.º 88/71 - Diário do Governo n.º 67/1971, Série I de 1971-03-20. -/
def a104989 : Act := { key := "DL 88/1971", title := "Decreto-Lei n.º 88/71 - Diário do Governo n.º 67/1971, Série I de 1971-03-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1971-03-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1971-03-20", refs := [{ act := "DL 49078/1969", art := "26", sub := "n1", ctx := "" }, { act := "DL 49078/1969", art := "29", sub := "", ctx := "" }, { act := "DL 88/1971", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1971-03-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1971-03-20", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1971-03-20", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1971-03-20", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1971-03-20", refs := [{ act := "DL 88/1971", art := "2", sub := "n1/q", ctx := "decreto" }, { act := "DL 88/1971", art := "2", sub := "n1/r", ctx := "decreto" }, { act := "DL 88/1971", art := "2", sub := "n1/s", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1971-03-20", refs := [{ act := "DL 88/1971", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1971-03-20", refs := [{ act := "DL 88/1971", art := "2", sub := "n1/r", ctx := "decreto" }, { act := "DL 88/1971", art := "2", sub := "n1/s", ctx := "decreto" }, { act := "DL 88/1971", art := "2", sub := "n1/u", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1971-03-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1971-03-20", refs := [] }
] }

end PtLaw.Acts