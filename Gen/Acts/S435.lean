import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Decreto do Governo 71/1983: Decreto do Governo n.º 71/83 - Diário da República n.º 199/1983, Série I de 1983-08-30. -/
def a150219 : Act := { key := "Decreto do Governo 71/1983", title := "Decreto do Governo n.º 71/83 - Diário da República n.º 199/1983, Série I de 1983-08-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "69", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "69", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "136", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "69", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "25", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "20", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "18", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "15", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "36", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "38", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "53", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "50", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "42", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "11", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "51", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "82", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "53", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "50", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "51", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "57", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "50", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "55", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "56", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "50", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "51", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "57", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "46", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "63", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "63", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "61", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "15", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "61", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "61", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "79", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "73", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "16", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "17", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "15", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "68", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "70", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "73", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "76", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "27", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "76", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "61", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "79", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "79", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "78", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1983-08-30", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1983-08-30", refs := [{ act := "Decreto do Governo 71/1983", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "17", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "24", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "19", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "23", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "33", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "47", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "36", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "50", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "57", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "61", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "74", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "86", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "62", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 71/1983", art := "79", sub := "", ctx := "decreto" }] }
] }

/-- DRR 21/1983/M: Decreto Regulamentar Regional n.º 21/83/M - Diário da República n.º 201/1983, Série I de 1983-09-01. -/
def a150248 : Act := { key := "DRR 21/1983/M", title := "Decreto Regulamentar Regional n.º 21/83/M - Diário da República n.º 201/1983, Série I de 1983-09-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-01", refs := [] }
] }

/-- DRR 39/1983/A: Decreto Regulamentar Regional n.º 39/83/A - Diário da República n.º 202/1983, Série I de 1983-09-02. -/
def a150254 : Act := { key := "DRR 39/1983/A", title := "Decreto Regulamentar Regional n.º 39/83/A - Diário da República n.º 202/1983, Série I de 1983-09-02.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-02", refs := [] }
] }

/-- DRR 40/1983/A: Decreto Regulamentar Regional n.º 40/83/A - Diário da República n.º 202/1983, Série I de 1983-09-02. -/
def a150255 : Act := { key := "DRR 40/1983/A", title := "Decreto Regulamentar Regional n.º 40/83/A - Diário da República n.º 202/1983, Série I de 1983-09-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-09-02", refs := [] }
] }

/-- DL 356/1983: Decreto-Lei n.º 356/83 - Diário da República n.º 202/1983, Série I de 1983-09-02. -/
def a150256 : Act := { key := "DL 356/1983", title := "Decreto-Lei n.º 356/83 - Diário da República n.º 202/1983, Série I de 1983-09-02.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1983-09-02", refs := [] }
] }

/-- DL 355/1983: Decreto-Lei n.º 355/83 - Diário da República n.º 202/1983, Série I de 1983-09-02. -/
def a150257 : Act := { key := "DL 355/1983", title := "Decreto-Lei n.º 355/83 - Diário da República n.º 202/1983, Série I de 1983-09-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-02", refs := [] }
] }

/-- DL 356-A/1983: Decreto-Lei n.º 356-A/83 - Diário da República n.º 202/1983, 1º Suplemento, Série I de 1983-09-02. -/
def a150258 : Act := { key := "DL 356-A/1983", title := "Decreto-Lei n.º 356-A/83 - Diário da República n.º 202/1983, 1º Suplemento, Série I de 1983-09-02.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-02", refs := [] }
] }

/-- DL 357/1983: Decreto-Lei n.º 357/83 - Diário da República n.º 203/1983, Série I de 1983-09-03. -/
def a150262 : Act := { key := "DL 357/1983", title := "Decreto-Lei n.º 357/83 - Diário da República n.º 203/1983, Série I de 1983-09-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-09-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-09-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-09-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-09-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-09-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-09-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-09-03", refs := [] }
] }

/-- DR 71/1983: Decreto Regulamentar n.º 71/83 - Diário da República n.º 203/1983, Série I de 1983-09-03. -/
def a150264 : Act := { key := "DR 71/1983", title := "Decreto Regulamentar n.º 71/83 - Diário da República n.º 203/1983, Série I de 1983-09-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-03", refs := [] }
] }

/-- Decreto 72/1983: DECRETO n.º 72/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 205, de 06.09.1983, Pág. 3139 -/
def a150273 : Act := { key := "Decreto 72/1983", title := "DECRETO n.º 72/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 205, de 06.09.1983, Pág. 3139", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "32", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "28", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "28", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "16", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "33", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "35", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "37", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "34", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto 72/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "4", sub := "", ctx := "" }, { act := "Decreto 72/1983", art := "5", sub := "", ctx := "" }, { act := "Decreto 72/1983", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto 72/1983", art := "11", sub := "", ctx := "decreto" }] }
] }

/-- Lei 16/1983: Lei n.º 16/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150274 : Act := { key := "Lei 16/1983", title := "Lei n.º 16/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Lei 17/1983: Lei n.º 17/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150275 : Act := { key := "Lei 17/1983", title := "Lei n.º 17/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Lei 18/1983: Lei n.º 18/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150276 : Act := { key := "Lei 18/1983", title := "Lei n.º 18/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 18/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Lei 19/1983: Lei n.º 19/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150277 : Act := { key := "Lei 19/1983", title := "Lei n.º 19/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 19/1983", art := "1", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 19/1983", art := "1", sub := "d", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 19/1983", art := "1", sub := "e", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 19/1983", art := "1", sub := "f", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Lei 20/1983: Lei n.º 20/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150278 : Act := { key := "Lei 20/1983", title := "Lei n.º 20/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Lei 21/1983: Lei n.º 21/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150279 : Act := { key := "Lei 21/1983", title := "Lei n.º 21/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Lei 22/1983: Lei n.º 22/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150280 : Act := { key := "Lei 22/1983", title := "Lei n.º 22/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Lei 23/1983: Lei n.º 23/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150281 : Act := { key := "Lei 23/1983", title := "Lei n.º 23/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 23/1983", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 23/1983", art := "5", sub := "b", ctx := "decreto" }, { act := "Lei 23/1983", art := "5", sub := "e", ctx := "decreto" }, { act := "Lei 23/1983", art := "5", sub := "f", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 23/1983", art := "15", sub := "n10", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Lei 23/1983", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1983-09-06", refs := [] }
] }

/-- Decreto do Governo 72/1983: Decreto do Governo n.º 72/83 - Diário da República n.º 205/1983, Série I de 1983-09-06. -/
def a150285 : Act := { key := "Decreto do Governo 72/1983", title := "Decreto do Governo n.º 72/83 - Diário da República n.º 205/1983, Série I de 1983-09-06.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "14", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "32", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "33", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "28", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "28", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "16", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "37", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-09-06", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "33", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "35", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "37", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "34", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-09-06", refs := [{ act := "Decreto do Governo 72/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "4", sub := "", ctx := "" }, { act := "Decreto do Governo 72/1983", art := "5", sub := "", ctx := "" }, { act := "Decreto do Governo 72/1983", art := "7", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "8", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "9", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "10", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 72/1983", art := "11", sub := "", ctx := "decreto" }] }
] }

/-- DRR 41/1983/A: Decreto Regulamentar Regional n.º 41/83/A - Diário da República n.º 206/1983, Série I de 1983-09-07. -/
def a150287 : Act := { key := "DRR 41/1983/A", title := "Decreto Regulamentar Regional n.º 41/83/A - Diário da República n.º 206/1983, Série I de 1983-09-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1983-09-07", refs := [] }
] }

/-- DRR 42/1983/A: Decreto Regulamentar Regional n.º 42/83/A - Diário da República n.º 206/1983, Série I de 1983-09-07. -/
def a150288 : Act := { key := "DRR 42/1983/A", title := "Decreto Regulamentar Regional n.º 42/83/A - Diário da República n.º 206/1983, Série I de 1983-09-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-07", refs := [] }
] }

/-- Lei 24/1983: Lei n.º 24/83 - Diário da República n.º 206/1983, Série I de 1983-09-07. -/
def a150289 : Act := { key := "Lei 24/1983", title := "Lei n.º 24/83 - Diário da República n.º 206/1983, Série I de 1983-09-07.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-07", refs := [] }
] }

/-- DLR 15/1983/M: Decreto Legislativo Regional n.º 15/83/M - Diário da República n.º 207/1983, Série I de 1983-09-08. -/
def a150291 : Act := { key := "DLR 15/1983/M", title := "Decreto Legislativo Regional n.º 15/83/M - Diário da República n.º 207/1983, Série I de 1983-09-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-08", refs := [{ act := "DLR 15/1983/M", art := "1", sub := "n2/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1983-09-08", refs := [{ act := "DLR 15/1983/M", art := "6", sub := "f", ctx := "decreto" }] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1983-09-08", refs := [{ act := "DLR 15/1983/M", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1983-09-08", refs := [] }
] }

/-- Lei 25/1983: Lei n.º 25/83 - Diário da República n.º 207/1983, Série I de 1983-09-08. -/
def a150293 : Act := { key := "Lei 25/1983", title := "Lei n.º 25/83 - Diário da República n.º 207/1983, Série I de 1983-09-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-08", refs := [{ act := "Lei 25/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Lei 25/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-08", refs := [] }
] }

/-- Lei 26/1983: Lei n.º 26/83 - Diário da República n.º 207/1983, Série I de 1983-09-08. -/
def a150294 : Act := { key := "Lei 26/1983", title := "Lei n.º 26/83 - Diário da República n.º 207/1983, Série I de 1983-09-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-08", refs := [] }
] }

/-- Lei 27/1983: Lei n.º 27/83 - Diário da República n.º 207/1983, Série I de 1983-09-08. -/
def a150295 : Act := { key := "Lei 27/1983", title := "Lei n.º 27/83 - Diário da República n.º 207/1983, Série I de 1983-09-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-08", refs := [] }
] }

/-- Lei 28/1983: Lei n.º 28/83 - Diário da República n.º 207/1983, Série I de 1983-09-08. -/
def a150296 : Act := { key := "Lei 28/1983", title := "Lei n.º 28/83 - Diário da República n.º 207/1983, Série I de 1983-09-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-08", refs := [] }
] }

/-- Lei 29/1983: Lei n.º 29/83 - Diário da República n.º 207/1983, Série I de 1983-09-08. -/
def a150297 : Act := { key := "Lei 29/1983", title := "Lei n.º 29/83 - Diário da República n.º 207/1983, Série I de 1983-09-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-08", refs := [] }
] }

/-- Lei 30/1983: Lei n.º 30/83 - Diário da República n.º 207/1983, Série I de 1983-09-08. -/
def a150298 : Act := { key := "Lei 30/1983", title := "Lei n.º 30/83 - Diário da República n.º 207/1983, Série I de 1983-09-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-08", refs := [] }
] }

/-- DRR 43/1983/A: Decreto Regulamentar Regional n.º 43/83/A - Diário da República n.º 209/1983, Série I de 1983-09-10. -/
def a150302 : Act := { key := "DRR 43/1983/A", title := "Decreto Regulamentar Regional n.º 43/83/A - Diário da República n.º 209/1983, Série I de 1983-09-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-09-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-09-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-09-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-09-10", refs := [] }
] }

/-- DL 358/1983: Decreto-Lei n.º 358/83 - Diário da República n.º 209/1983, Série I de 1983-09-10. -/
def a150303 : Act := { key := "DL 358/1983", title := "Decreto-Lei n.º 358/83 - Diário da República n.º 209/1983, Série I de 1983-09-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-10", refs := [{ act := "DL 228/1979", art := "3", sub := "", ctx := "" }, { act := "DL 228/1979", art := "1", sub := "n1", ctx := "" }, { act := "DL 228/1979", art := "1", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-10", refs := [{ act := "DL 358/1983", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-10", refs := [{ act := "DL 358/1983", art := "4", sub := "", ctx := "decreto" }, { act := "DL 228/1979", art := "2", sub := "", ctx := "" }, { act := "Lei 41/2013", art := "520", sub := "", ctx := "" }] }
] }

/-- DL 359/1983: Decreto-Lei n.º 359/83 - Diário da República n.º 211/1983, Série I de 1983-09-13. -/
def a150309 : Act := { key := "DL 359/1983", title := "Decreto-Lei n.º 359/83 - Diário da República n.º 211/1983, Série I de 1983-09-13.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1983-09-13", refs := [{ act := "DL 359/1983", art := "28", sub := "n1/i", ctx := "decreto" }] }
] }

/-- RAR 8/1983: Resolução da Assembleia da República n.º 8/83 - Diário da República n.º 211/1983, Série I de 1983-09-13. -/
def a150312 : Act := { key := "RAR 8/1983", title := "Resolução da Assembleia da República n.º 8/83 - Diário da República n.º 211/1983, Série I de 1983-09-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "64", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "64", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "64", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "14", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "66", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "11", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "23", sub := "a", ctx := "decreto" }, { act := "RAR 8/1983", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "24", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "20", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "14", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "19", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "23", sub := "a", ctx := "decreto" }, { act := "RAR 8/1983", art := "42", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "6", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "35", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "47", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "49", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "52", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "54", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "56", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "57", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "3", sub := "n3", ctx := "decreto" }, { act := "RAR 8/1983", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "43", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "31", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1983-09-13", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "64", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1983-09-13", refs := [{ act := "RAR 8/1983", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 8/1983", art := "33", sub := "", ctx := "decreto" }] }
] }

/-- DL 360/1983: Decreto-Lei n.º 360/83 - Diário da República n.º 212/1983, Série I de 1983-09-14. -/
def a150328 : Act := { key := "DL 360/1983", title := "Decreto-Lei n.º 360/83 - Diário da República n.º 212/1983, Série I de 1983-09-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-14", refs := [{ act := "DL 360/1983", art := "1", sub := "", ctx := "decreto" }, { act := "DL 360/1983", art := "2", sub := "", ctx := "decreto" }, { act := "DL 360/1983", art := "3", sub := "", ctx := "decreto" }, { act := "DL 360/1983", art := "4", sub := "", ctx := "decreto" }, { act := "DL 360/1983", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-14", refs := [{ act := "DL 165/1982", art := "19", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-14", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-09-14", refs := [] }
] }

/-- Decreto 73/1983: DECRETO n.º 73/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 213, de 15.09.1983, Pág. 3274 -/
def a150334 : Act := { key := "Decreto 73/1983", title := "DECRETO n.º 73/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 213, de 15.09.1983, Pág. 3274", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-15", refs := [{ act := "Decreto 73/1983", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-15", refs := [] }
] }

/-- DL 361/1983: Decreto-Lei n.º 361/83 - Diário da República n.º 213/1983, Série I de 1983-09-15. -/
def a150335 : Act := { key := "DL 361/1983", title := "Decreto-Lei n.º 361/83 - Diário da República n.º 213/1983, Série I de 1983-09-15.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1983-09-15", refs := [] }
] }

/-- DR 72/1983: Decreto Regulamentar n.º 72/83 - Diário da República n.º 213/1983, Série I de 1983-09-15. -/
def a150336 : Act := { key := "DR 72/1983", title := "Decreto Regulamentar n.º 72/83 - Diário da República n.º 213/1983, Série I de 1983-09-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-15", refs := [] }
] }

/-- DR 73/1983: Decreto Regulamentar n.º 73/83 - Diário da República n.º 213/1983, Série I de 1983-09-15. -/
def a150337 : Act := { key := "DR 73/1983", title := "Decreto Regulamentar n.º 73/83 - Diário da República n.º 213/1983, Série I de 1983-09-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-15", refs := [] }
] }

/-- Decreto 74/1983: DECRETO n.º 74/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 213, de 15.09.1983, Pág. 3277 -/
def a150339 : Act := { key := "Decreto 74/1983", title := "DECRETO n.º 74/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 213, de 15.09.1983, Pág. 3277", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-15", refs := [{ act := "Decreto 74/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 74/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 74/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-15", refs := [{ act := "Decreto 74/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-15", refs := [] }
] }

/-- Decreto do Governo 73/1983: Decreto do Governo n.º 73/83 - Diário da República n.º 213/1983, Série I de 1983-09-15. -/
def a150340 : Act := { key := "Decreto do Governo 73/1983", title := "Decreto do Governo n.º 73/83 - Diário da República n.º 213/1983, Série I de 1983-09-15.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-15", refs := [{ act := "Decreto do Governo 73/1983", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-15", refs := [] }
] }

/-- Decreto do Governo 74/1983: Decreto do Governo n.º 74/83 - Diário da República n.º 213/1983, Série I de 1983-09-15. -/
def a150341 : Act := { key := "Decreto do Governo 74/1983", title := "Decreto do Governo n.º 74/83 - Diário da República n.º 213/1983, Série I de 1983-09-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-15", refs := [{ act := "Decreto do Governo 74/1983", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 74/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 74/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-15", refs := [{ act := "Decreto do Governo 74/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-15", refs := [] }
] }

/-- DRR 44/1983/A: Decreto Regulamentar Regional n.º 44/83/A - Diário da República n.º 214/1983, Série I de 1983-09-16. -/
def a150343 : Act := { key := "DRR 44/1983/A", title := "Decreto Regulamentar Regional n.º 44/83/A - Diário da República n.º 214/1983, Série I de 1983-09-16.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1983-09-16", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1983-09-16", refs := [] }
] }

/-- DL 362/1983: Decreto-Lei n.º 362/83 - Diário da República n.º 217/1983, Série I de 1983-09-20. -/
def a150358 : Act := { key := "DL 362/1983", title := "Decreto-Lei n.º 362/83 - Diário da República n.º 217/1983, Série I de 1983-09-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1983-09-20", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1983-09-20", refs := [] }
] }

/-- Decreto 75/1983: DECRETO n.º 75/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 217, de 20.09.1983, Pág. 3303 -/
def a150364 : Act := { key := "Decreto 75/1983", title := "DECRETO n.º 75/83 - DIARIO DA REPUBLICA - 1.ª SERIE, Nº 217, de 20.09.1983, Pág. 3303", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto 75/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto 75/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto 75/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 75/1983", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 75/1983", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 75/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto 75/1983", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto 75/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 75/1983", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 75/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 75/1983", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto do Governo 75/1983: Decreto do Governo n.º 75/83 - Diário da República n.º 217/1983, Série I de 1983-09-20. -/
def a150367 : Act := { key := "Decreto do Governo 75/1983", title := "Decreto do Governo n.º 75/83 - Diário da República n.º 217/1983, Série I de 1983-09-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto do Governo 75/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto do Governo 75/1983", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto do Governo 75/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 75/1983", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 75/1983", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 75/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto do Governo 75/1983", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-20", refs := [{ act := "Decreto do Governo 75/1983", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 75/1983", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 75/1983", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto do Governo 75/1983", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DRR 22/1983/M: Decreto Regulamentar Regional n.º 22/83/M - Diário da República n.º 220/1983, Série I de 1983-09-23. -/
def a150376 : Act := { key := "DRR 22/1983/M", title := "Decreto Regulamentar Regional n.º 22/83/M - Diário da República n.º 220/1983, Série I de 1983-09-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "3", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "10", sub := "n1/b", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "10", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "9", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "5", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "10", sub := "", ctx := "" }, { act := "DRR 22/1983/M", art := "11", sub := "", ctx := "" }, { act := "DRR 22/1983/M", art := "12", sub := "", ctx := "" }, { act := "DRR 22/1983/M", art := "25", sub := "a", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "25", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "25", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "10", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "11", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "27", sub := "n2/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "27", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "26", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "20", sub := "n2", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "20", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "26", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "26", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "36", sub := "c", ctx := "decreto" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DL 542/1979", art := "9", sub := "n1", ctx := "" }, { act := "DL 542/1979", art := "16", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "51", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "50", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "51", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "52", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1983-09-23", refs := [{ act := "DRR 22/1983/M", art := "50", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "51", sub := "", ctx := "decreto" }, { act := "DRR 22/1983/M", art := "52", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1983-09-23", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1983-09-23", refs := [] }
] }

/-- DRR 45/1983/A: Decreto Regulamentar Regional n.º 45/83/A - Diário da República n.º 221/1983, Série I de 1983-09-24. -/
def a150379 : Act := { key := "DRR 45/1983/A", title := "Decreto Regulamentar Regional n.º 45/83/A - Diário da República n.º 221/1983, Série I de 1983-09-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-24", refs := [] }
] }

/-- DL 363/1983: Decreto-Lei n.º 363/83 - Diário da República n.º 224/1983, Série I de 1983-09-28. -/
def a150418 : Act := { key := "DL 363/1983", title := "Decreto-Lei n.º 363/83 - Diário da República n.º 224/1983, Série I de 1983-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1983-09-28", refs := [] }
] }

/-- DL 364/1983: Decreto-Lei n.º 364/83 - Diário da República n.º 224/1983, Série I de 1983-09-28. -/
def a150419 : Act := { key := "DL 364/1983", title := "Decreto-Lei n.º 364/83 - Diário da República n.º 224/1983, Série I de 1983-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-28", refs := [] }
] }

/-- DL 365/1983: Decreto-Lei n.º 365/83 - Diário da República n.º 224/1983, Série I de 1983-09-28. -/
def a150420 : Act := { key := "DL 365/1983", title := "Decreto-Lei n.º 365/83 - Diário da República n.º 224/1983, Série I de 1983-09-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-28", refs := [{ act := "DL 47107/1966", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-28", refs := [] }
] }

/-- Portaria 903/1983: Portaria n.º 903/83 - Diário da República n.º 225/1983, Série I de 1983-09-29. -/
def a150435 : Act := { key := "Portaria 903/1983", title := "Portaria n.º 903/83 - Diário da República n.º 225/1983, Série I de 1983-09-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-09-29", refs := [{ act := "DL 66/1980", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-09-29", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-09-29", refs := [] }
] }

/-- DL 366/1983: Decreto-Lei n.º 366/83 - Diário da República n.º 226/1983, Série I de 1983-09-30. -/
def a150440 : Act := { key := "DL 366/1983", title := "Decreto-Lei n.º 366/83 - Diário da República n.º 226/1983, Série I de 1983-09-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-09-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-09-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-09-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-09-30", refs := [] }
] }

/-- Portaria 906/1983: Portaria n.º 906/83 - Diário da República n.º 226/1983, Série I de 1983-09-30. -/
def a150442 : Act := { key := "Portaria 906/1983", title := "Portaria n.º 906/83 - Diário da República n.º 226/1983, Série I de 1983-09-30.", articles := [
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-09-30", refs := [] }
] }

/-- Portaria 909/1983: Portaria n.º 909/83 - Diário da República n.º 227/1983, Série I de 1983-10-01. -/
def a150464 : Act := { key := "Portaria 909/1983", title := "Portaria n.º 909/83 - Diário da República n.º 227/1983, Série I de 1983-10-01.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-10-01", refs := [] }
] }

/-- DL 367/1983: Decreto-Lei n.º 367/83 - Diário da República n.º 229/1983, Série I de 1983-10-04. -/
def a150474 : Act := { key := "DL 367/1983", title := "Decreto-Lei n.º 367/83 - Diário da República n.º 229/1983, Série I de 1983-10-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-10-04", refs := [] }
] }

/-- DL 368/1983: Decreto-Lei n.º 368/83 - Diário da República n.º 229/1983, Série I de 1983-10-04. -/
def a150475 : Act := { key := "DL 368/1983", title := "Decreto-Lei n.º 368/83 - Diário da República n.º 229/1983, Série I de 1983-10-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1983-10-04", refs := [] }
] }

/-- DL 368-B/1983: Decreto-Lei n.º 368-B/83 - Diário da República n.º 229/1983, 2º Suplemento, Série I de 1983-10-04. -/
def a150476 : Act := { key := "DL 368-B/1983", title := "Decreto-Lei n.º 368-B/83 - Diário da República n.º 229/1983, 2º Suplemento, Série I de 1983-10-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-10-04", refs := [{ act := "Lei 30/1978", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-10-04", refs := [{ act := "DL 368-B/1983", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-10-04", refs := [] }
] }

/-- DL 368-C/1983: Decreto-Lei n.º 368-C/83 - Diário da República n.º 229/1983, 2º Suplemento, Série I de 1983-10-04. -/
def a150477 : Act := { key := "DL 368-C/1983", title := "Decreto-Lei n.º 368-C/83 - Diário da República n.º 229/1983, 2º Suplemento, Série I de 1983-10-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1983-10-04", refs := [] }
] }

/-- DL 368-D/1983: Decreto-Lei n.º 368-D/83 - Diário da República n.º 229/1983, 2º Suplemento, Série I de 1983-10-04. -/
def a150478 : Act := { key := "DL 368-D/1983", title := "Decreto-Lei n.º 368-D/83 - Diário da República n.º 229/1983, 2º Suplemento, Série I de 1983-10-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1983-10-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1983-10-04", refs := [] }
] }

/-- DL 369/1983: Decreto-Lei n.º 369/83 - Diário da República n.º 230/1983, Série I de 1983-10-06. -/
def a150484 : Act := { key := "DL 369/1983", title := "Decreto-Lei n.º 369/83 - Diário da República n.º 230/1983, Série I de 1983-10-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1983-10-06", refs := [{ act := "DL 369/1983", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1983-10-06", refs := [{ act := "DL 369/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1983-10-06", refs := [{ act := "DL 369/1983", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1983-10-06", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1983-10-06", refs := [] }
] }

end PtLaw.Acts