import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 228/2013: Portaria n.º 228/2013  - Diário da República n.º 134/2013, Série I de 2013-07-15 -/
def a4747 : Act := { key := "Portaria 228/2013", title := "Portaria n.º 228/2013  - Diário da República n.º 134/2013, Série I de 2013-07-15", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2020-02-20", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 172/2013: Portaria n.º 172/2013  - Diário da República n.º 85/2013, Série I de 2013-05-03 -/
def a4748 : Act := { key := "Portaria 172/2013", title := "Portaria n.º 172/2013  - Diário da República n.º 85/2013, Série I de 2013-05-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2020-06-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2020-06-26", refs := [{ act := "DL 182/1995", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2020-06-26", refs := [{ act := "Portaria 172/2013", art := "4", sub := "", ctx := "decreto" }, { act := "Portaria 172/2013", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 172/2013", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 172/2013", art := "2", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2020-06-26", refs := [{ act := "Portaria 172/2013", art := "2", sub := "n1", ctx := "decreto" }, { act := "Portaria 172/2013", art := "2", sub := "n2", ctx := "decreto" }, { act := "Portaria 172/2013", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 172/2013", art := "2", sub := "n2/a", ctx := "decreto" }, { act := "Portaria 172/2013", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 172/2013", art := "5", sub := "n2", ctx := "decreto" }, { act := "Portaria 172/2013", art := "5", sub := "n3", ctx := "decreto" }, { act := "Portaria 172/2013", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 251/2012", art := "15", sub := "n3", ctx := "" }, { act := "Portaria 251/2012", art := "15", sub := "n4", ctx := "" }, { act := "Portaria 172/2013", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 172/2013", art := "4", sub := "", ctx := "decreto" }, { act := "Portaria 251/2012", art := "15", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 172/2013", art := "5", sub := "n2", ctx := "decreto" }, { act := "Portaria 172/2013", art := "5", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12-A", status := .inForce, vigor := "2020-06-26", refs := [{ act := "Portaria 172/2013", art := "5", sub := "n4", ctx := "decreto" }, { act := "Portaria 172/2013", art := "5", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 251/2012", art := "14", sub := "n3", ctx := "" }, { act := "DL 240/2004", art := "11", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 261/2013: Portaria n.º 261/2013  - Diário da República n.º 156/2013, Série I de 2013-08-14 -/
def a4749 : Act := { key := "Portaria 261/2013", title := "Portaria n.º 261/2013  - Diário da República n.º 156/2013, Série I de 2013-08-14", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "2021-01-17", refs := [{ act := "Lei 39/2009", art := "3", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2021-01-17", refs := [{ act := "Lei 34/2013", art := "18", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "18", sub := "n2", ctx := "" }, { act := "Portaria 261/2013", art := "5", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2021-01-17", refs := [{ act := "Lei 39/2009", art := "13", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "60", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "2021-01-17", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "2021-01-17", refs := [{ act := "Lei 34/2013", art := "59", sub := "n3/d", ctx := "" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 124-A/2013: Portaria n.º 124-A/2013  - Diário da República n.º 61/2013, 1º Suplemento, Série I de 2013-03-27 -/
def a4750 : Act := { key := "Portaria 124-A/2013", title := "Portaria n.º 124-A/2013  - Diário da República n.º 61/2013, 1º Suplemento, Série I de 2013-03-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 75/2013: Portaria n.º 75/2013  - Diário da República n.º 34/2013, Série I de 2013-02-18 -/
def a4751 : Act := { key := "Portaria 75/2013", title := "Portaria n.º 75/2013  - Diário da República n.º 34/2013, Série I de 2013-02-18", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2022-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 154/2013: Portaria n.º 154/2013  - Diário da República n.º 75/2013, Série I de 2013-04-17 -/
def a4752 : Act := { key := "Portaria 154/2013", title := "Portaria n.º 154/2013  - Diário da República n.º 75/2013, Série I de 2013-04-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 52/2013: Portaria n.º 52/2013  - Diário da República n.º 25/2013, Série I de 2013-02-05 -/
def a4753 : Act := { key := "Portaria 52/2013", title := "Portaria n.º 52/2013  - Diário da República n.º 25/2013, Série I de 2013-02-05", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2023-01-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 52/2013", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 242/2013: Portaria n.º 242/2013  - Diário da República n.º 148/2013, Série I de 2013-08-02 -/
def a4754 : Act := { key := "Portaria 242/2013", title := "Portaria n.º 242/2013  - Diário da República n.º 148/2013, Série I de 2013-08-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 71/1998", art := "4", sub := "", ctx := "" }, { act := "DL 389/1999", art := "2", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "7", sub := "", ctx := "anexo" }, { act := "Portaria 242/2013", art := "5", sub := "n2", ctx := "anexo" }, { act := "Portaria 242/2013", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "18", sub := "n1/d", ctx := "anexo" }, { act := "Portaria 242/2013", art := "18", sub := "n1/e", ctx := "anexo" }, { act := "Portaria 242/2013", art := "8", sub := "", ctx := "anexo" }, { act := "Portaria 242/2013", art := "18", sub := "n1/i", ctx := "anexo" }, { act := "Lei 71/1998", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 71/1998", art := "8", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "12", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 389/1999", art := "16", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 242/2013", art := "8", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2023-02-07", refs := [{ act := "Portaria 242/2013", art := "4", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2023-02-07", refs := [] }
] }

/-- Portaria 105/2013: Portaria n.º 105/2013  - Diário da República n.º 51/2013, Série I de 2013-03-13 -/
def a4755 : Act := { key := "Portaria 105/2013", title := "Portaria n.º 105/2013  - Diário da República n.º 51/2013, Série I de 2013-03-13", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "5", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "6", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "7", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "8", status := .revoked, vigor := "2026-08-01", refs := [] },
    { ctx := "corpo", label := "9", status := .revoked, vigor := "2026-08-01", refs := [] }
] }

/-- Portaria 29/2013: Portaria n.º 29/2013  - Diário da República n.º 20/2013, Série I de 2013-01-29 -/
def a4756 : Act := { key := "Portaria 29/2013", title := "Portaria n.º 29/2013  - Diário da República n.º 20/2013, Série I de 2013-01-29", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2025-09-06", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2025-09-06", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2025-09-06", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2025-09-06", refs := [] },
    { ctx := "corpo", label := "5", status := .revoked, vigor := "2025-09-06", refs := [] },
    { ctx := "corpo", label := "6", status := .revoked, vigor := "2025-09-06", refs := [] },
    { ctx := "corpo", label := "7", status := .revoked, vigor := "2025-09-06", refs := [] }
] }

/-- Portaria 229/2013: Portaria n.º 229/2013  - Diário da República n.º 137/2013, Série I de 2013-07-18 -/
def a4757 : Act := { key := "Portaria 229/2013", title := "Portaria n.º 229/2013  - Diário da República n.º 137/2013, Série I de 2013-07-18", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "5", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "6", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "7", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "8", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "9", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "10", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "11", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "12", status := .revoked, vigor := "2025-05-28", refs := [] },
    { ctx := "corpo", label := "13", status := .revoked, vigor := "2025-05-28", refs := [] }
] }

/-- Portaria 207-A/2013: Portaria n.º 207-A/2013  - Diário da República n.º 120/2013, 1º Suplemento, Série I de 2013-06-25 -/
def a4758 : Act := { key := "Portaria 207-A/2013", title := "Portaria n.º 207-A/2013  - Diário da República n.º 120/2013, 1º Suplemento, Série I de 2013-06-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 2/1998", art := "116", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2015-07-03", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "2015-07-03", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 207-A/2013", art := "8", sub := "", ctx := "" }, { act := "Lei 13/2013", art := "4", sub := "n3", ctx := "" }, { act := "Portaria 207-A/2013", art := "10", sub := "", ctx := "" }, { act := "Portaria 207-A/2013", art := "11", sub := "", ctx := "" }] }
] }

/-- Portaria 282/2013: Portaria n.º 282/2013  - Diário da República n.º 166/2013, Série I de 2013-08-29 -/
def a4759 : Act := { key := "Portaria 282/2013", title := "Portaria n.º 282/2013  - Diário da República n.º 166/2013, Série I de 2013-08-29", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-11-01", refs := [{ act := "Lei 41/2013", art := "132", sub := "", ctx := "" }, { act := "Lei 41/2013", art := "720", sub := "n2", ctx := "" }, { act := "Lei 41/2013", art := "749", sub := "n8", ctx := "" }, { act := "Lei 41/2013", art := "724", sub := "n6", ctx := "" }, { act := "Lei 32/2014", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-11-01", refs := [{ act := "Lei 41/2013", art := "724", sub := "", ctx := "" }, { act := "Lei 41/2013", art := "725", sub := "", ctx := "" }, { act := "Lei 41/2013", art := "720", sub := "n2", ctx := "" }, { act := "Lei 41/2013", art := "749", sub := "n8", ctx := "" }, { act := "Lei 41/2013", art := "724", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "724", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "164", sub := "n2/c", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2018-09-30", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2018-09-30", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "749", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2018-09-30", refs := [{ act := "Lei 41/2013", art := "719", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "780", sub := "n3", ctx := "" }, { act := "Lei 41/2013", art := "780", sub := "n8", ctx := "" }, { act := "Lei 41/2013", art := "780", sub := "n13", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2018-09-30", refs := [{ act := "Lei 41/2013", art := "817", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 282/2013", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 282/2013", art := "21", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "825", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2018-09-30", refs := [{ act := "DL 88/2003", art := "123", sub := "n1/o", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "814", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "836", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "816", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "720", sub := "n8", ctx := "" }, { act := "Lei 41/2013", art := "720", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "720", sub := "n4", ctx := "" }, { act := "Lei 41/2013", art := "720", sub := "n2", ctx := "" }, { act := "DL 88/2003", art := "129", sub := "n2", ctx := "" }, { act := "Lei 41/2013", art := "721", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 88/2003", art := "129", sub := "n1", ctx := "" }, { act := "Lei 41/2013", art := "720", sub := "n2", ctx := "" }, { act := "DL 88/2003", art := "129", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "720", sub := "n2", ctx := "" }, { act := "DL 88/2003", art := "129", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2018-09-30", refs := [{ act := "Portaria 282/2013", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "748", sub := "", ctx := "" }, { act := "Lei 41/2013", art := "749", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 34/2008", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "794", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "2020-10-13", refs := [{ act := "Portaria 282/2013", art := "54", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 88/2003", art := "127", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 282/2013", art := "52", sub := "n3", ctx := "decreto" }, { act := "Lei 41/2013", art := "720", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 201/2003", art := "8", sub := "n2", ctx := "" }, { act := "DL 201/2003", art := "8", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "164", sub := "n2/c", ctx := "" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 41/2013", art := "118", sub := "n2", ctx := "" }, { act := "Lei 41/2013", art := "127", sub := "", ctx := "" }, { act := "Lei 41/2013", art := "129", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 282/2013", art := "43", sub := "", ctx := "decreto" }, { act := "Portaria 282/2013", art := "55", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 280/2013: Portaria n.º 280/2013  - Diário da República n.º 163/2013, Série I de 2013-08-26 -/
def a4760 : Act := { key := "Portaria 280/2013", title := "Portaria n.º 280/2013  - Diário da República n.º 163/2013, Série I de 2013-08-26", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2017-05-29", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "5", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "6", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "7", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "8", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "9", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "10", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "11", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "12", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "12-A", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "13", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "14", status := .revoked, vigor := "2024-12-03", refs := [] },
    { ctx := "corpo", label := "15", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "15-A", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "15-B", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "16", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "17", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "18", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "19", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "20", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "21", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "22", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "23", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "24", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "25", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "26", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "26-A", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "27", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "27-A", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "28", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "29", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "30", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "31", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "32", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "33", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "34", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "35", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "36", status := .revoked, vigor := "2024-12-03", refs := [] },
    { ctx := "corpo", label := "37", status := .revoked, vigor := "2025-10-20", refs := [] },
    { ctx := "corpo", label := "38", status := .revoked, vigor := "2025-10-20", refs := [] }
] }

/-- Portaria 278/2013: Portaria n.º 278/2013  - Diário da República n.º 163/2013, Série I de 2013-08-26 -/
def a4761 : Act := { key := "Portaria 278/2013", title := "Portaria n.º 278/2013  - Diário da República n.º 163/2013, Série I de 2013-08-26", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-03-01", refs := [{ act := "Portaria 278/2013", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 23/2013", art := "13", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 278/2013", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-03-01", refs := [{ act := "Portaria 278/2013", art := "13", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 278/2013", art := "2", sub := "n3", ctx := "decreto" }, { act := "Portaria 278/2013", art := "2", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 278/2013", art := "5", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 278/2013", art := "6", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 278/2013", art := "12", sub := "n2", ctx := "decreto" }, { act := "Portaria 278/2013", art := "12", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-03-01", refs := [{ act := "Portaria 278/2013", art := "26-A", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 23/2013", art := "83", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2015-03-01", refs := [{ act := "Lei 23/2013", art := "66", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2015-03-01", refs := [{ act := "Portaria 278/2013", art := "5", sub := "n1/a", ctx := "decreto" }, { act := "Portaria 278/2013", art := "5", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2015-03-01", refs := [{ act := "Portaria 278/2013", art := "18", sub := "n4", ctx := "decreto" }, { act := "Portaria 278/2013", art := "18", sub := "n12", ctx := "decreto" }, { act := "Portaria 278/2013", art := "18", sub := "n6/c", ctx := "decreto" }, { act := "Portaria 278/2013", art := "18", sub := "n14", ctx := "decreto" }, { act := "Portaria 278/2013", art := "18", sub := "n15", ctx := "decreto" }, { act := "Portaria 278/2013", art := "19", sub := "n3", ctx := "decreto" }, { act := "Portaria 278/2013", art := "19", sub := "n5", ctx := "decreto" }, { act := "Lei 23/2013", art := "48", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "24-A", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "24-B", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "24-C", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2015-03-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26-A", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26-B", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26-C", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2004", art := "16", sub := "n2", ctx := "" }, { act := "Lei 34/2004", art := "16", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "26-D", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26-E", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 278/2013", art := "21", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "26-F", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26-G", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2004", art := "16", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "26-H", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "26-I", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2004", art := "13", sub := "", ctx := "" }, { act := "Portaria 278/2013", art := "26-A", sub := "", ctx := "decreto" }, { act := "Portaria 278/2013", art := "18", sub := "n6/c", ctx := "decreto" }, { act := "Portaria 278/2013", art := "25", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 23/2013", art := "80", sub := "", ctx := "" }, { act := "Lei 23/2013", art := "80", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 23/2013", art := "47", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 9/2013: Portaria n.º 9/2013  - Diário da República n.º 7/2013, Série I de 2013-01-10 -/
def a4762 : Act := { key := "Portaria 9/2013", title := "Portaria n.º 9/2013  - Diário da República n.º 7/2013, Série I de 2013-01-10", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "2024-02-16", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "2024-02-16", refs := [] }
] }

/-- Portaria 11/2013: Portaria n.º 11/2013  - Diário da República n.º 8/2013, Série I de 2013-01-11 -/
def a4763 : Act := { key := "Portaria 11/2013", title := "Portaria n.º 11/2013  - Diário da República n.º 8/2013, Série I de 2013-01-11", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "2022-04-02", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "2022-04-02", refs := [] }
] }

/-- Portaria 155/2013: Portaria n.º 155/2013  - Diário da República n.º 76/2013, Série I de 2013-04-18 -/
def a4764 : Act := { key := "Portaria 155/2013", title := "Portaria n.º 155/2013  - Diário da República n.º 76/2013, Série I de 2013-04-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2026-05-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2026-05-30", refs := [{ act := "Portaria 131/2017", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2026-05-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2026-05-30", refs := [{ act := "Portaria 155/2013", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2026-05-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 59/2013: Portaria n.º 59/2013  - Diário da República n.º 29/2013, Série I de 2013-02-11 -/
def a4765 : Act := { key := "Portaria 59/2013", title := "Portaria n.º 59/2013  - Diário da República n.º 29/2013, Série I de 2013-02-11", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 66/2010", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2017-04-25", refs := [{ act := "DL 66/2010", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 349-A/2013: Portaria n.º 349-A/2013  - Diário da República n.º 232/2013, 1º Suplemento, Série I de 2013-11-29 -/
def a4766 : Act := { key := "Portaria 349-A/2013", title := "Portaria n.º 349-A/2013  - Diário da República n.º 232/2013, 1º Suplemento, Série I de 2013-11-29", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2020-12-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2020-12-08", refs := [] }
] }

/-- Portaria 78/2013: Portaria n.º 78/2013  - Diário da República n.º 35/2013, Série I de 2013-02-19 -/
def a4767 : Act := { key := "Portaria 78/2013", title := "Portaria n.º 78/2013  - Diário da República n.º 35/2013, Série I de 2013-02-19", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "2015-05-22", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 74-A/2013: Portaria n.º 74-A/2013  - Diário da República n.º 33/2013, 1º Suplemento, Série I de 2013-02-15 -/
def a4768 : Act := { key := "Portaria 74-A/2013", title := "Portaria n.º 74-A/2013  - Diário da República n.º 33/2013, 1º Suplemento, Série I de 2013-02-15", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "5", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "6", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "7", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "8", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "9", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "10", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "11", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "12", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "13", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "14", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "15", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "16", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "17", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "18", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "19", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "20", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "21", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "22", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "23", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "24", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "25", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "26", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "27", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "28", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "29", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "30", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "31", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "32", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "33", status := .revoked, vigor := "2018-08-24", refs := [] },
    { ctx := "corpo", label := "34", status := .revoked, vigor := "2018-08-24", refs := [] }
] }

/-- Portaria 257/2013: Portaria n.º 257/2013  - Diário da República n.º 155/2013, Série I de 2013-08-13 -/
def a4769 : Act := { key := "Portaria 257/2013", title := "Portaria n.º 257/2013  - Diário da República n.º 155/2013, Série I de 2013-08-13", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2016-12-06", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2016-12-06", refs := [] }
] }

/-- Portaria 288/2013: Portaria n.º 288/2013  - Diário da República n.º 182/2013, Série I de 2013-09-20 -/
def a4770 : Act := { key := "Portaria 288/2013", title := "Portaria n.º 288/2013  - Diário da República n.º 182/2013, Série I de 2013-09-20", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2019-08-31", refs := [] },
    { ctx := "corpo", label := "2", status := .revoked, vigor := "2019-08-31", refs := [] },
    { ctx := "corpo", label := "3", status := .revoked, vigor := "2019-08-31", refs := [] },
    { ctx := "corpo", label := "4", status := .revoked, vigor := "2019-08-31", refs := [] },
    { ctx := "corpo", label := "5", status := .revoked, vigor := "2019-08-31", refs := [] },
    { ctx := "corpo", label := "6", status := .revoked, vigor := "2019-08-31", refs := [] },
    { ctx := "corpo", label := "7", status := .revoked, vigor := "2019-08-31", refs := [] },
    { ctx := "corpo", label := "8", status := .revoked, vigor := "2019-08-31", refs := [] }
] }

/-- Portaria 226/2013: Portaria n.º 226/2013  - Diário da República n.º 133/2013, Série I de 2013-07-12 -/
def a4771 : Act := { key := "Portaria 226/2013", title := "Portaria n.º 226/2013  - Diário da República n.º 133/2013, Série I de 2013-07-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-03-11", refs := [{ act := "Lei 6/2006", art := "30", sub := "", ctx := "" }, { act := "Lei 6/2006", art := "37", sub := "", ctx := "" }, { act := "Lei 6/2006", art := "50", sub := "", ctx := "" }, { act := "Lei 6/2006", art := "54", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 158/2006", art := "19", sub := "", ctx := "" }, { act := "DL 158/2006", art := "19-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-03-11", refs := [{ act := "Lei 6/2006", art := "51", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 6/2006", art := "50", sub := "", ctx := "" }, { act := "Lei 6/2006", art := "54", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 20/2013: Portaria n.º 20/2013  - Diário da República n.º 15/2013, Série I de 2013-01-22 -/
def a4772 : Act := { key := "Portaria 20/2013", title := "Portaria n.º 20/2013  - Diário da República n.º 15/2013, Série I de 2013-01-22", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "2016-11-19", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 272/2013: Portaria n.º 272/2013  - Diário da República n.º 159/2013, Série I de 2013-08-20 -/
def a4773 : Act := { key := "Portaria 272/2013", title := "Portaria n.º 272/2013  - Diário da República n.º 159/2013, Série I de 2013-08-20", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "12", sub := "n2", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "2", sub := "g", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "56", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "12", sub := "n3", ctx := "" }] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "2015-04-14", refs := [{ act := "Portaria 272/2013", art := "2", sub := "", ctx := "corpo" }, { act := "Lei 9/2009", art := "47", sub := "", ctx := "" }, { act := "Lei 9/2009", art := "5", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 272/2013", art := "2", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "2015-04-14", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "2015-04-14", refs := [{ act := "Portaria 272/2013", art := "5", sub := "n2/f", ctx := "corpo" }] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 272/2013", art := "8", sub := "n1", ctx := "corpo" }] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "26", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 273/2013: Portaria n.º 273/2013  - Diário da República n.º 159/2013, Série I de 2013-08-20 -/
def a4774 : Act := { key := "Portaria 273/2013", title := "Portaria n.º 273/2013  - Diário da República n.º 159/2013, Série I de 2013-08-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "8", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "10", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "11", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "20", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "27", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "28", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "29", sub := "", ctx := "" }, { act := "Lei 39/2009", art := "10-A", sub := "n8", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "32", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "33", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "34", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "37", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "51", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "56", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "31", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "7", sub := "n4", ctx := "decreto" }, { act := "Lei 34/2013", art := "31", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "7", sub := "", ctx := "decreto" }, { act := "Portaria 273/2013", art := "7", sub := "n2", ctx := "decreto" }, { act := "Lei 34/2013", art := "31", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/c", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "47", sub := "n3/d", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/a", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/b", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/c", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/d", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/e", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "9", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "9", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "9", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "7", sub := "", ctx := "decreto" }, { act := "Lei 34/2013", art := "3", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "7", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "20", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "4", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "56", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "22", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n1/e", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n1/c", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n1/f", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n1/g", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n8", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n9", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n11", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "22", sub := "n1", ctx := "decreto" }, { act := "Portaria 273/2013", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 273/2013", art := "22", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "47", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "48", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "49", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "50", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "47", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "48", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "49", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "50", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "51", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "34", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "18", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "20", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "20-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "17", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "22", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "56", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "22", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n1/c", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n1/f", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n1/g", ctx := "" }, { act := "Lei 34/2013", art := "24", sub := "n4", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n8", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n9", ctx := "" }, { act := "Lei 34/2013", art := "22", sub := "n11", ctx := "" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 273/2013", art := "44", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "31", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "7", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "8", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "30", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/c", ctx := "" }, { act := "Lei 34/2013", art := "3", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "19", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "25", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "37", sub := "n3/a", ctx := "" }] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "3", sub := "n1/c", ctx := "" }, { act := "Lei 34/2013", art := "8", sub := "", ctx := "" }, { act := "Lei 34/2013", art := "4-A", sub := "", ctx := "" }, { act := "Portaria 273/2013", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "67", sub := "n2", ctx := "decreto" }, { act := "Lei 34/2013", art := "4-A", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "67", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "59", sub := "n3/c", ctx := "" }] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "46", sub := "n1/e", ctx := "" }] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 273/2013", art := "25", sub := "n1/d", ctx := "decreto" }, { act := "Portaria 273/2013", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "37", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "33", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "32", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "32", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "26", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "18", sub := "n10", ctx := "" }] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "31", sub := "n7", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "8", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "8", sub := "n2/a", ctx := "" }, { act := "Lei 34/2013", art := "26", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "94", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "8", sub := "n2", ctx := "decreto" }, { act := "Lei 34/2013", art := "18", sub := "n10", ctx := "" }, { act := "Lei 34/2013", art := "68", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "95", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "31", sub := "n7", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "96", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "8", sub := "n2", ctx := "" }, { act := "Portaria 273/2013", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "97", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "68", sub := "n7", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "31", sub := "n7", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "99", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "8", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "31", sub := "n7", ctx := "" }, { act := "Lei 34/2013", art := "68", sub := "n7", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n2", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n3", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n5", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "101", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "7", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "8", sub := "n1", ctx := "" }, { act := "Portaria 273/2013", art := "7", sub := "n1", ctx := "decreto" }, { act := "Portaria 273/2013", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "70", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "103", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "104", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "105", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Portaria 273/2013", art := "103", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "106", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "11", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "107", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "108", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "11", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "109", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "59", sub := "n3/d", ctx := "" }] },
    { ctx := "decreto", label := "110", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "11", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "111", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "8", sub := "", ctx := "" }, { act := "Portaria 273/2013", art := "8", sub := "", ctx := "decreto" }, { act := "Portaria 273/2013", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "112", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "113", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "113-A", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "9", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "114", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "115", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 34/2013", art := "31", sub := "n1", ctx := "" }, { act := "Lei 34/2013", art := "31", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "116", status := .inForce, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "117", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "118", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "119", status := .inForce, vigor := "2021-02-16", refs := [{ act := "Lei 34/2013", art := "37", sub := "n1/f", ctx := "" }] },
    { ctx := "decreto", label := "120", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "121", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "122", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "123", status := .revoked, vigor := "2021-02-16", refs := [] },
    { ctx := "decreto", label := "124", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "125", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 349-C/2013: Portaria n.º 349-C/2013  - Diário da República n.º 233/2013, 2º Suplemento, Série I de 2013-12-02 -/
def a4775 : Act := { key := "Portaria 349-C/2013", title := "Portaria n.º 349-C/2013  - Diário da República n.º 233/2013, 2º Suplemento, Série I de 2013-12-02", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2020-12-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2020-12-08", refs := [] }
] }

/-- Portaria 357/2013: Portaria n.º 357/2013  - Diário da República n.º 239/2013, Série I de 2013-12-10 -/
def a4776 : Act := { key := "Portaria 357/2013", title := "Portaria n.º 357/2013  - Diário da República n.º 239/2013, Série I de 2013-12-10", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2016-12-17", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2016-12-17", refs := [] }
] }

/-- Portaria 55/2013: Portaria n.º 55/2013  - Diário da República n.º 27/2013, Série I de 2013-02-07 -/
def a4777 : Act := { key := "Portaria 55/2013", title := "Portaria n.º 55/2013  - Diário da República n.º 27/2013, Série I de 2013-02-07", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 19/2010", art := "4", sub := "n6", ctx := "" }] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 55/2013", art := "1", sub := "n1", ctx := "corpo" }] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 18/2008", art := "259", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 204-B/2013: Portaria n.º 204-B/2013  - Diário da República n.º 115/2013, 2º Suplemento, Série I de 2013-06-18 -/
def a4778 : Act := { key := "Portaria 204-B/2013", title := "Portaria n.º 204-B/2013  - Diário da República n.º 115/2013, 2º Suplemento, Série I de 2013-06-18", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "10-A", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2017-04-08", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2017-04-08", refs := [] }
] }

/-- Portaria 349-D/2013: Portaria n.º 349-D/2013  - Diário da República n.º 233/2013, 2º Suplemento, Série I de 2013-12-02 -/
def a4779 : Act := { key := "Portaria 349-D/2013", title := "Portaria n.º 349-D/2013  - Diário da República n.º 233/2013, 2º Suplemento, Série I de 2013-12-02", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2020-12-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2020-12-08", refs := [] }
] }

/-- Portaria 248/2013: Portaria n.º 248/2013  - Diário da República n.º 149/2013, Série I de 2013-08-05 -/
def a4780 : Act := { key := "Portaria 248/2013", title := "Portaria n.º 248/2013  - Diário da República n.º 149/2013, Série I de 2013-08-05", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2016-02-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 81/2009", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2016-02-15", refs := [{ act := "DL 82/2009", art := "9", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 67/1998", art := "14", sub := "", ctx := "" }, { act := "Lei 67/1998", art := "15", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2016-02-15", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2016-02-15", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2016-02-15", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2016-02-15", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2016-02-15", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2016-02-15", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 67/1998", art := "3", sub := "d", ctx := "" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 81/2009", art := "22", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2016-02-15", refs := [{ act := "Portaria 248/2013", art := "8", sub := "", ctx := "anexo" }, { act := "Lei 81/2009", art := "21", sub := "", ctx := "" }, { act := "Lei 81/2009", art := "22", sub := "", ctx := "" }] }
] }

/-- Portaria 296-A/2013: Portaria n.º 296-A/2013  - Diário da República n.º 190/2013, 1º Suplemento, Série I de 2013-10-02 -/
def a4781 : Act := { key := "Portaria 296-A/2013", title := "Portaria n.º 296-A/2013  - Diário da República n.º 190/2013, 1º Suplemento, Série I de 2013-10-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 5/2004", art := "96", sub := "n4", ctx := "" }, { act := "Lei 5/2004", art := "99", sub := "n2", ctx := "" }, { act := "Lei 5/2004", art := "99", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 5/2004", art := "105", sub := "n1/a", ctx := "" }, { act := "Lei 5/2004", art := "105", sub := "n1/c", ctx := "" }, { act := "Lei 5/2004", art := "105", sub := "n1/d", ctx := "" }, { act := "Lei 5/2004", art := "105", sub := "n1/b", ctx := "" }, { act := "Lei 5/2004", art := "105", sub := "n1/e", ctx := "" }, { act := "Lei 5/2004", art := "105", sub := "n1/f", ctx := "" }, { act := "DL 151-A/2000", art := "19", sub := "n1", ctx := "" }, { act := "DL 151-A/2000", art := "19", sub := "n7", ctx := "" }, { act := "DL 53/2009", art := "19", sub := "n1", ctx := "" }, { act := "DL 47/2000", art := "11", sub := "n1", ctx := "" }, { act := "DL 123/2009", art := "56", sub := "", ctx := "" }, { act := "DL 123/2009", art := "86", sub := "", ctx := "" }, { act := "DL 177/1999", art := "11", sub := "n1", ctx := "" }, { act := "DL 177/1999", art := "11", sub := "n2", ctx := "" }, { act := "Lei 17/2012", art := "44", sub := "n1", ctx := "" }, { act := "Lei 17/2012", art := "44", sub := "n2", ctx := "" }] },
    { ctx := "anexo3", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 5/2004", art := "105", sub := "n1/b", ctx := "" }, { act := "Lei 5/2004", art := "105", sub := "n1/e", ctx := "" }, { act := "Lei 5/2004", art := "105", sub := "n1/f", ctx := "" }, { act := "Lei 17/2012", art := "44", sub := "n2", ctx := "" }] },
    { ctx := "anexo3", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 5/2004", art := "21", sub := "n7", ctx := "" }, { act := "Lei 5/2004", art := "21-A", sub := "n2/b", ctx := "" }, { act := "Lei 17/2012", art := "33", sub := "", ctx := "" }, { act := "Lei 17/2012", art := "26", sub := "n2", ctx := "" }] },
    { ctx := "anexo3", label := "5", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "6", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "7", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "8", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "9", status := .revoked, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 151-A/2000", art := "19", sub := "n5", ctx := "" }] },
    { ctx := "anexo3", label := "17", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 151-A/2000", art := "13", sub := "", ctx := "" }] },
    { ctx := "anexo3", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo3", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 90/2013: Portaria n.º 90/2013  - Diário da República n.º 42/2013, Série I de 2013-02-28 -/
def a4782 : Act := { key := "Portaria 90/2013", title := "Portaria n.º 90/2013  - Diário da República n.º 42/2013, Série I de 2013-02-28", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "2-A", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "6-A", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "6-B", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2022-09-15", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2022-09-15", refs := [] }
] }

/-- Portaria 220/2013: Portaria n.º 220/2013  - Diário da República n.º 127/2013, Série I de 2013-07-04 -/
def a4783 : Act := { key := "Portaria 220/2013", title := "Portaria n.º 220/2013  - Diário da República n.º 127/2013, Série I de 2013-07-04", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-03-01", refs := [{ act := "DL 28/2004", art := "34", sub := "", ctx := "" }, { act := "DL 91/2009", art := "79", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 138/2013: Portaria n.º 138/2013  - Diário da República n.º 64/2013, Série I de 2013-04-02 -/
def a4784 : Act := { key := "Portaria 138/2013", title := "Portaria n.º 138/2013  - Diário da República n.º 64/2013, Série I de 2013-04-02", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "2026-05-27", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "2026-05-27", refs := [] }
] }

/-- Portaria 366/2013: Portaria n.º 366/2013  - Diário da República n.º 248/2013, Série I de 2013-12-23 -/
def a4785 : Act := { key := "Portaria 366/2013", title := "Portaria n.º 366/2013  - Diário da República n.º 248/2013, Série I de 2013-12-23", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 62/2020", art := "14", sub := "", ctx := "" }, { act := "Portaria 366/2013", art := "7", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 62/2020", art := "14", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 205/2013: Portaria n.º 205/2013  - Diário da República n.º 116/2013, Série I de 2013-06-19 -/
def a4786 : Act := { key := "Portaria 205/2013", title := "Portaria n.º 205/2013  - Diário da República n.º 116/2013, Série I de 2013-06-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 205/2013", art := "6", sub := "", ctx := "anexo" }, { act := "Portaria 205/2013", art := "7", sub := "", ctx := "anexo" }, { act := "Portaria 205/2013", art := "15", sub := "n5/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 205/2013", art := "5", sub := "", ctx := "anexo" }, { act := "Portaria 205/2013", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 205/2013", art := "8", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2013-11-04", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 205/2013", art := "15", sub := "n6/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 243/2013: Portaria n.º 243/2013  - Diário da República n.º 148/2013, Série I de 2013-08-02 -/
def a4787 : Act := { key := "Portaria 243/2013", title := "Portaria n.º 243/2013  - Diário da República n.º 148/2013, Série I de 2013-08-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 172/2006", art := "33-G", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 172/2006", art := "33-G", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 92/2010", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-05-18", refs := [{ act := "DL 172/2006", art := "33-F", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 243/2013", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "5", sub := "n1/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2015-05-18", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-05-18", refs := [{ act := "DL 172/2006", art := "33-F", sub := "n2", ctx := "" }, { act := "DL 172/2006", art := "33-F", sub := "n4", ctx := "" }, { act := "DL 172/2006", art := "33-K", sub := "", ctx := "" }, { act := "DL 172/2006", art := "33-F", sub := "", ctx := "" }, { act := "Portaria 243/2013", art := "7", sub := "", ctx := "decreto" }, { act := "Portaria 243/2013", art := "11", sub := "", ctx := "decreto" }, { act := "Portaria 243/2013", art := "19", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-05-18", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "11", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "11", sub := "n2", ctx := "decreto" }, { act := "Portaria 243/2013", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-05-18", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "1", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 172/2006", art := "29", sub := "", ctx := "" }, { act := "DL 172/2006", art := "33-C", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "16", sub := "n6", ctx := "decreto" }, { act := "Portaria 243/2013", art := "16", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 172/2006", art := "21", sub := "", ctx := "" }, { act := "DL 172/2006", art := "21", sub := "n5", ctx := "" }, { act := "DL 172/2006", art := "21", sub := "n7", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2015-05-18", refs := [] },
    { ctx := "decreto", label := "25-A", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "25", sub := "n1/d", ctx := "decreto" }] },
    { ctx := "decreto", label := "25-B", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "25", sub := "n1/b", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2015-05-18", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "25-A", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "25-A", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "25-A", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "25-A", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "11", sub := "", ctx := "decreto" }, { act := "Portaria 243/2013", art := "20", sub := "", ctx := "decreto" }, { act := "Portaria 243/2013", art := "23", sub := "", ctx := "decreto" }, { act := "Portaria 243/2013", art := "10", sub := "n11", ctx := "decreto" }, { act := "Portaria 243/2013", art := "19", sub := "n2", ctx := "decreto" }, { act := "Portaria 243/2013", art := "19", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 172/2006", art := "68", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2015-05-18", refs := [{ act := "DL 215-B/2012", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "35-A", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "25-A", sub := "", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n2", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "35-B", status := .inForce, vigor := "2015-05-18", refs := [{ act := "Portaria 243/2013", art := "35", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n2", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n1", ctx := "decreto" }, { act := "Portaria 243/2013", art := "25-A", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 368/2013: Portaria n.º 368/2013  - Diário da República n.º 249/2013, Série I de 2013-12-24 -/
def a4788 : Act := { key := "Portaria 368/2013", title := "Portaria n.º 368/2013  - Diário da República n.º 249/2013, Série I de 2013-12-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Lei 57/1998", art := "15", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 121/1992", art := "5", sub := "n2", ctx := "" }, { act := "DL 447/1988", art := "3", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 368/2013", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 368/2013", art := "6", sub := "", ctx := "anexo" }, { act := "Portaria 368/2013", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 368/2013", art := "9", sub := "n6", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 306/2013: Portaria n.º 306/2013  - Diário da República n.º 202/2013, Série I de 2013-10-18 -/
def a4789 : Act := { key := "Portaria 306/2013", title := "Portaria n.º 306/2013  - Diário da República n.º 202/2013, Série I de 2013-10-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 81/2008", art := "3", sub := "n1/a/ii", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 306/2013", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 306/2013", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 306/2013", art := "5", sub := "n1/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 81/2008", art := "11", sub := "", ctx := "" }, { act := "Portaria 306/2013", art := "5", sub := "n1/a", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 81/2008", art := "16", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 306/2013", art := "4", sub := "", ctx := "anexo" }, { act := "Portaria 306/2013", art := "9", sub := "n1/a", ctx := "anexo" }, { act := "Portaria 306/2013", art := "9", sub := "n1/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 196/2013: Portaria n.º 196/2013  - Diário da República n.º 102/2013, Série I de 2013-05-28 -/
def a4790 : Act := { key := "Portaria 196/2013", title := "Portaria n.º 196/2013  - Diário da República n.º 102/2013, Série I de 2013-05-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 42/2013", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 42/2013", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 200/2013: Portaria n.º 200/2013  - Diário da República n.º 105/2013, Série I de 2013-05-31 -/
def a4791 : Act := { key := "Portaria 200/2013", title := "Portaria n.º 200/2013  - Diário da República n.º 105/2013, Série I de 2013-05-31", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 217/2013: Portaria n.º 217/2013  - Diário da República n.º 126/2013, Série I de 2013-07-03 -/
def a4792 : Act := { key := "Portaria 217/2013", title := "Portaria n.º 217/2013  - Diário da República n.º 126/2013, Série I de 2013-07-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2025-09-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "n2", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n3", ctx := "" }, { act := "Portaria 217/2013", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "n4", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 217/2013", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 232/2013: Portaria n.º 232/2013  - Diário da República n.º 139/2013, Série I de 2013-07-22 -/
def a4793 : Act := { key := "Portaria 232/2013", title := "Portaria n.º 232/2013  - Diário da República n.º 139/2013, Série I de 2013-07-22", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "n4", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 232/2013", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 258/2013: Portaria n.º 258/2013  - Diário da República n.º 155/2013, Série I de 2013-08-13 -/
def a4794 : Act := { key := "Portaria 258/2013", title := "Portaria n.º 258/2013  - Diário da República n.º 155/2013, Série I de 2013-08-13", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2013-11-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 186/2006", art := "2", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 186/2006", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 18/2008", art := "55", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "31", sub := "", ctx := "anexo" }, { act := "Portaria 258/2013", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "1", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "12", sub := "", ctx := "" }, { act := "Portaria 258/2013", art := "10", sub := "", ctx := "anexo" }, { act := "Portaria 258/2013", art := "32", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "17", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "17", sub := "", ctx := "anexo" }, { act := "Portaria 258/2013", art := "35", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "17", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "18", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 4/2015", art := "100", sub := "", ctx := "" }, { act := "DL 4/2015", art := "101", sub := "", ctx := "" }, { act := "DL 4/2015", art := "155", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "10", sub := "n5/h", ctx := "anexo" }, { act := "Portaria 258/2013", art := "10", sub := "n5/i", ctx := "anexo" }] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 258/2013", art := "17", sub := "n1/a", ctx := "" }, { act := "Portaria 258/2013", art := "17", sub := "n1/c", ctx := "" }, { act := "Portaria 258/2013", art := "17", sub := "n1/f", ctx := "" }] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 178/2013: Portaria n.º 178/2013  - Diário da República n.º 91/2013, Série I de 2013-05-13 -/
def a4795 : Act := { key := "Portaria 178/2013", title := "Portaria n.º 178/2013  - Diário da República n.º 91/2013, Série I de 2013-05-13", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 151/2013: Portaria n.º 151/2013  - Diário da República n.º 74/2013, Série I de 2013-04-16 -/
def a4796 : Act := { key := "Portaria 151/2013", title := "Portaria n.º 151/2013  - Diário da República n.º 74/2013, Série I de 2013-04-16", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2026-02-07", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 151/2013", art := "1", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 58/2013: Portaria n.º 58/2013  - Diário da República n.º 29/2013, Série I de 2013-02-11 -/
def a4797 : Act := { key := "Portaria 58/2013", title := "Portaria n.º 58/2013  - Diário da República n.º 29/2013, Série I de 2013-02-11", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 90/2014: Portaria n.º 90/2014  - Diário da República n.º 78/2014, Série I de 2014-04-22 -/
def a4798 : Act := { key := "Portaria 90/2014", title := "Portaria n.º 90/2014  - Diário da República n.º 78/2014, Série I de 2014-04-22", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2023-11-16", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2023-11-16", refs := [] }
] }

/-- Portaria 194/2014: Portaria n.º 194/2014  - Diário da República n.º 188/2014, Série I de 2014-09-30 -/
def a4799 : Act := { key := "Portaria 194/2014", title := "Portaria n.º 194/2014  - Diário da República n.º 188/2014, Série I de 2014-09-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2026-07-01", refs := [{ act := "Portaria 194/2014", art := "6", sub := "n1/c", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "13-A", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2026-07-01", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "4-A", status := .inForce, vigor := "2017-02-03", refs := [{ act := "Portaria 194/2014", art := "3", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "2026-07-01", refs := [] }
] }

/-- Portaria 1059/2014: Portaria n.º 1059/2014  - Diário da República n.º 244/2014, Série II de 2014-12-18 -/
def a4800 : Act := { key := "Portaria 1059/2014", title := "Portaria n.º 1059/2014  - Diário da República n.º 244/2014, Série II de 2014-12-18", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2014", art := "6", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 55/2014", art := "7", sub := "n1/e", ctx := "" }, { act := "DL 55/2014", art := "5", sub := "n5", ctx := "" }, { act := "DL 55/2014", art := "5", sub := "n7", ctx := "" }, { act := "DL 55/2014", art := "2", sub := "", ctx := "" }, { act := "DL 55/2014", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2-A", status := .inForce, vigor := "2017-04-11", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 230/2014: Portaria n.º 230/2014  - Diário da República n.º 218/2014, Série I de 2014-11-11 -/
def a4801 : Act := { key := "Portaria 230/2014", title := "Portaria n.º 230/2014  - Diário da República n.º 218/2014, Série I de 2014-11-11", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2021-04-23", refs := [{ act := "DL 159/2014", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2021-04-23", refs := [{ act := "DL 159/2014", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2021-04-23", refs := [{ act := "Portaria 230/2014", art := "2", sub := "a", ctx := "decreto" }, { act := "Portaria 230/2014", art := "2", sub := "c", ctx := "decreto" }, { act := "Portaria 230/2014", art := "2", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2021-04-23", refs := [{ act := "DL 159/2014", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 137/2014", art := "31", sub := "n1/m", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2021-04-23", refs := [{ act := "Portaria 230/2014", art := "12", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 230/2014", art := "5", sub := "", ctx := "decreto" }, { act := "Portaria 230/2014", art := "6", sub := "", ctx := "decreto" }, { act := "Portaria 230/2014", art := "7", sub := "", ctx := "decreto" }, { act := "DL 159/2014", art := "11", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2021-04-23", refs := [{ act := "DL 159/2014", art := "11", sub := "", ctx := "" }, { act := "DL 159/2014", art := "21", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2018-11-27", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 230/2014", art := "11", sub := "n1/i", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2021-04-23", refs := [{ act := "DL 159/2014", art := "24", sub := "", ctx := "" }, { act := "DL 159/2014", art := "26", sub := "", ctx := "" }, { act := "DL 195/2012", art := "12", sub := "", ctx := "" }, { act := "Portaria 230/2014", art := "11", sub := "n1/l", ctx := "decreto" }, { act := "Portaria 230/2014", art := "11", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2021-04-23", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2016-12-01", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2021-04-23", refs := [] }
] }

/-- Portaria 260-A/2014: Portaria n.º 260-A/2014  - Diário da República n.º 241/2014, 1º Suplemento, Série I de 2014-12-15 -/
def a4802 : Act := { key := "Portaria 260-A/2014", title := "Portaria n.º 260-A/2014  - Diário da República n.º 241/2014, 1º Suplemento, Série I de 2014-12-15", articles := [
    { ctx := "corpo", label := "1", status := .inForce, vigor := "2017-06-26", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 139/2012", art := "14", sub := "", ctx := "" }, { act := "DL 139/2012", art := "12", sub := "n3", ctx := "" }] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "2017-06-26", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "2017-06-26", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "2017-06-26", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 260-A/2014", art := "3", sub := "", ctx := "corpo" }, { act := "Portaria 260-A/2014", art := "5", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 260-A/2014", art := "3", sub := "", ctx := "corpo" }, { act := "Portaria 260-A/2014", art := "4", sub := "", ctx := "corpo" }, { act := "Portaria 260-A/2014", art := "5", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 260-A/2014", art := "10", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "13", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 260-A/2014", art := "3", sub := "", ctx := "corpo" }, { act := "Portaria 260-A/2014", art := "5", sub := "", ctx := "corpo" }] },
    { ctx := "corpo", label := "13-A", status := .inForce, vigor := "2017-06-26", refs := [{ act := "DL 176/2014", art := "8", sub := "n2", ctx := "" }, { act := "DLR 21/2010/A", art := "6", sub := "", ctx := "" }] },
    { ctx := "corpo", label := "13-B", status := .inForce, vigor := "2017-06-26", refs := [{ act := "DL 176/2014", art := "9", sub := "n3", ctx := "" }, { act := "DL 176/2014", art := "8", sub := "n2", ctx := "" }] },
    { ctx := "corpo", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "16", status := .revoked, vigor := "2017-06-26", refs := [] }
] }

/-- Portaria 15/2014: Portaria n.º 15/2014  - Diário da República n.º 16/2014, Série I de 2014-01-23 -/
def a4803 : Act := { key := "Portaria 15/2014", title := "Portaria n.º 15/2014  - Diário da República n.º 16/2014, Série I de 2014-01-23", articles := [
    { ctx := "corpo", label := "1", status := .revoked, vigor := "2019-07-20", refs := [] },
    { ctx := "corpo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "corpo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 175/2014: Portaria n.º 175/2014  - Diário da República n.º 174/2014, Série I de 2014-09-10 -/
def a4804 : Act := { key := "Portaria 175/2014", title := "Portaria n.º 175/2014  - Diário da República n.º 174/2014, Série I de 2014-09-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2017-08-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 382/1999", art := "1", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 263/2014: Portaria n.º 263/2014  - Diário da República n.º 242/2014, Série I de 2014-12-16 -/
def a4805 : Act := { key := "Portaria 263/2014", title := "Portaria n.º 263/2014  - Diário da República n.º 242/2014, Série I de 2014-12-16", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 263/2014", art := "2", sub := "", ctx := "anexo" }, { act := "Portaria 263/2014", art := "7", sub := "", ctx := "anexo" }, { act := "Portaria 263/2014", art := "6", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2017-11-09", refs := [{ act := "DL 287/2007", art := "15", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 263/2014", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1900-01-01", refs := [{ act := "DL 47344/1966", art := "559", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 263/2014", art := "6", sub := "", ctx := "anexo" }, { act := "Portaria 263/2014", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 263/2014", art := "6", sub := "", ctx := "anexo" }, { act := "Portaria 263/2014", art := "7", sub := "", ctx := "anexo" }, { act := "DL 4/2015", art := "152", sub := "", ctx := "" }, { act := "Portaria 263/2014", art := "8", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

/-- Portaria 155/2014: Portaria n.º 155/2014  - Diário da República n.º 151/2014, Série I de 2014-08-07 -/
def a4806 : Act := { key := "Portaria 155/2014", title := "Portaria n.º 155/2014  - Diário da República n.º 151/2014, Série I de 2014-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1900-01-01", refs := [{ act := "Portaria 155/2014", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2017-12-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1900-01-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1900-01-01", refs := [] }
] }

end PtLaw.Acts