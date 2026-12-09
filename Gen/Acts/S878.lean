import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Portaria 339/2015: Portaria n.º 339/2015 - Diário da República n.º 197/2015, Série I de 2015-10-08. -/
def a259020 : Act := { key := "Portaria 339/2015", title := "Portaria n.º 339/2015 - Diário da República n.º 197/2015, Série I de 2015-10-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-08", refs := [] }
] }

/-- DL 223/2015: Decreto-Lei n.º 223/2015 - Diário da República n.º 197/2015, Série I de 2015-10-08. -/
def a259021 : Act := { key := "DL 223/2015", title := "Decreto-Lei n.º 223/2015 - Diário da República n.º 197/2015, Série I de 2015-10-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-08", refs := [] }
] }

/-- DL 224/2015: Decreto-Lei n.º 224/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09. -/
def a259023 : Act := { key := "DL 224/2015", title := "Decreto-Lei n.º 224/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 220/2008", art := "32", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "12", sub := "n5", ctx := "anexo2" }, { act := "DL 224/2015", art := "12", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "12", sub := "n4", ctx := "anexo2" }, { act := "DL 224/2015", art := "8", sub := "n1", ctx := "anexo2" }, { act := "DL 224/2015", art := "10", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "8", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "8", sub := "n1/a", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "11", sub := "n3", ctx := "anexo2" }, { act := "DL 224/2015", art := "8", sub := "n1/a", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "10", sub := "n3/n", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "14-A", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "6", sub := "n3", ctx := "anexo2" }, { act := "DL 224/2015", art := "6", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "6", sub := "n3", ctx := "anexo2" }, { act := "DL 224/2015", art := "6", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "34", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "6", sub := "n2", ctx := "anexo2" }, { act := "DL 224/2015", art := "15", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "23", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "16", sub := "n3", ctx := "anexo2" }, { act := "DL 224/2015", art := "5", sub := "n2", ctx := "anexo2" }, { act := "DL 224/2015", art := "30", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "19", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "21", sub := "n1", ctx := "anexo2" }, { act := "DL 224/2015", art := "21", sub := "n2", ctx := "anexo2" }, { act := "DL 224/2015", art := "21", sub := "n3", ctx := "anexo2" }, { act := "DL 224/2015", art := "34", sub := "n2", ctx := "anexo2" }, { act := "DL 224/2015", art := "17", sub := "n1", ctx := "anexo2" }, { act := "DL 224/2015", art := "17", sub := "n2", ctx := "anexo2" }, { act := "DL 224/2015", art := "17", sub := "n3", ctx := "anexo2" }, { act := "Portaria 773/2009", art := "32", sub := "", ctx := "" }, { act := "Portaria 773/2009", art := "3", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "16", sub := "", ctx := "anexo2" }, { act := "DL 224/2015", art := "5", sub := "n2", ctx := "anexo2" }, { act := "DL 224/2015", art := "30", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "30", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "34", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "6", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "35", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "36", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "37", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo2", label := "38", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "32", sub := "", ctx := "anexo2" }] },
    { ctx := "anexo6", label := "1", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "2", sub := "", ctx := "anexo6" }] },
    { ctx := "anexo6", label := "2", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo6", label := "3", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "anexo7", label := "1", status := .inForce, vigor := "2015-10-09", refs := [{ act := "DL 224/2015", art := "17", sub := "n2", ctx := "" }] },
    { ctx := "anexo7", label := "2", status := .inForce, vigor := "2015-10-09", refs := [] }
] }

/-- DL 227/2015: Decreto-Lei n.º 227/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09. -/
def a259024 : Act := { key := "DL 227/2015", title := "Decreto-Lei n.º 227/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-09", refs := [] }
] }

/-- DL 228/2015: Decreto-Lei n.º 228/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09. -/
def a259025 : Act := { key := "DL 228/2015", title := "Decreto-Lei n.º 228/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-09", refs := [] }
] }

/-- DL 229/2015: Decreto-Lei n.º 229/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09. -/
def a259026 : Act := { key := "DL 229/2015", title := "Decreto-Lei n.º 229/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-09", refs := [] }
] }

/-- Portaria 341/2015: Portaria n.º 341/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09. -/
def a259027 : Act := { key := "Portaria 341/2015", title := "Portaria n.º 341/2015 - Diário da República n.º 198/2015, Série I de 2015-10-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "2015-10-09", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "2015-10-09", refs := [] }
] }

/-- DL 230/2015: Decreto-Lei n.º 230/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12. -/
def a259029 : Act := { key := "DL 230/2015", title := "Decreto-Lei n.º 230/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-12", refs := [{ act := "DL 230/2015", art := "2", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2015-10-12", refs := [] }
] }

/-- Portaria 344/2015: Portaria n.º 344/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12. -/
def a259030 : Act := { key := "Portaria 344/2015", title := "Portaria n.º 344/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2015-10-12", refs := [] }
] }

/-- Portaria 345/2015: Portaria n.º 345/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12. -/
def a259031 : Act := { key := "Portaria 345/2015", title := "Portaria n.º 345/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-12", refs := [{ act := "DL 153/2003", art := "13", sub := "", ctx := "" }, { act := "DL 178/2006", art := "7", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-12", refs := [] }
] }

/-- Portaria 346/2015: Portaria n.º 346/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12. -/
def a259032 : Act := { key := "Portaria 346/2015", title := "Portaria n.º 346/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-12", refs := [] }
] }

/-- Portaria 347/2015: Portaria n.º 347/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12. -/
def a259033 : Act := { key := "Portaria 347/2015", title := "Portaria n.º 347/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-12", refs := [] }
] }

/-- DL 231/2015: Decreto-Lei n.º 231/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12. -/
def a259034 : Act := { key := "DL 231/2015", title := "Decreto-Lei n.º 231/2015 - Diário da República n.º 199/2015, Série I de 2015-10-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-12", refs := [{ act := "DL 47344/1966", art := "158", sub := "n1", ctx := "" }, { act := "DL 47344/1966", art := "167", sub := "n1", ctx := "" }, { act := "DL 47344/1966", art := "168", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2015-10-12", refs := [{ act := "DL 231/2015", art := "14", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2015-10-12", refs := [{ act := "DL 231/2015", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2015-10-12", refs := [{ act := "DL 231/2015", art := "12", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2015-10-12", refs := [{ act := "DL 231/2015", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2015-10-12", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2015-10-12", refs := [] }
] }

/-- Portaria 349/2015: Portaria n.º 349/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259035 : Act := { key := "Portaria 349/2015", title := "Portaria n.º 349/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "6", sub := "n3", ctx := "" }, { act := "Lei 32/2014", art := "7", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "10", sub := "", ctx := "" }, { act := "Lei 32/2014", art := "12", sub := "", ctx := "" }, { act := "Lei 32/2014", art := "13", sub := "n5", ctx := "" }, { act := "Lei 32/2014", art := "14", sub := "n2", ctx := "" }, { act := "Lei 32/2014", art := "13", sub := "n3", ctx := "" }, { act := "Lei 32/2014", art := "13", sub := "n4", ctx := "" }, { act := "Portaria 349/2015", art := "2", sub := "", ctx := "decreto" }, { act := "Lei 32/2014", art := "11", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "8", sub := "n1", ctx := "" }, { act := "Lei 32/2014", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "6", sub := "", ctx := "" }, { act := "Lei 32/2014", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "20", sub := "n1/b", ctx := "" }, { act := "Lei 32/2014", art := "20", sub := "n5", ctx := "" }, { act := "Lei 32/2014", art := "12", sub := "n1/a", ctx := "" }, { act := "Lei 34/2004", art := "13", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 34/2004", art := "16", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 32/2014", art := "28", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- DL 232/2015: Decreto-Lei n.º 232/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259036 : Act := { key := "DL 232/2015", title := "Decreto-Lei n.º 232/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 18/2008", art := "472", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 3/2004", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- DL 233/2015: Decreto-Lei n.º 233/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259037 : Act := { key := "DL 233/2015", title := "Decreto-Lei n.º 233/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 50/2006", art := "69", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 150/2008", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- Portaria 350/2015: Portaria n.º 350/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259038 : Act := { key := "Portaria 350/2015", title := "Portaria n.º 350/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 382/1999", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 350/2015", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "n2", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 350/2015", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "n4", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 350/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- Portaria 351/2015: Portaria n.º 351/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259039 : Act := { key := "Portaria 351/2015", title := "Portaria n.º 351/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 382/1999", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 351/2015", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 351/2015", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "n4", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 351/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- DL 234/2015: Decreto-Lei n.º 234/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259040 : Act := { key := "DL 234/2015", title := "Decreto-Lei n.º 234/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 234/2015", art := "1", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 234/2015", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 47344/1966", art := "721", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 234/2015", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 234/2015", art := "15", sub := "n1/a", ctx := "anexo" }, { act := "DL 234/2015", art := "8", sub := "n2", ctx := "anexo" }, { act := "DL 234/2015", art := "15", sub := "n1/b", ctx := "anexo" }, { act := "DL 234/2015", art := "11", sub := "n2", ctx := "anexo" }, { act := "DL 234/2015", art := "11", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 234/2015", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 234/2015", art := "3", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 234/2015", art := "6", sub := "", ctx := "anexo" }, { act := "DL 234/2015", art := "8", sub := "n2", ctx := "anexo" }, { act := "DL 234/2015", art := "11", sub := "n2", ctx := "anexo" }, { act := "DL 234/2015", art := "15", sub := "n3", ctx := "anexo" }, { act := "DL 234/2015", art := "20", sub := "n1", ctx := "anexo" }, { act := "DL 234/2015", art := "21", sub := "n1", ctx := "anexo" }, { act := "DL 234/2015", art := "25", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- Portaria 353/2015: Portaria n.º 353/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259041 : Act := { key := "Portaria 353/2015", title := "Portaria n.º 353/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- Portaria 354/2015: Portaria n.º 354/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13. -/
def a259042 : Act := { key := "Portaria 354/2015", title := "Portaria n.º 354/2015 - Diário da República n.º 200/2015, Série I de 2015-10-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 985/2009", art := "9", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 137/2014", art := "39", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 354/2015", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 354/2015", art := "5", sub := "", ctx := "" }, { act := "Portaria 354/2015", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 354/2015", art := "7", sub := "", ctx := "decreto" }, { act := "Portaria 354/2015", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 985/2009", art := "12", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 354/2015", art := "5", sub := "n4", ctx := "" }, { act := "Portaria 354/2015", art := "6", sub := "", ctx := "decreto" }, { act := "Portaria 354/2015", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Lei 119/2015", art := "87", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 354/2015", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2015-10-13", refs := [{ act := "DL 13/2015", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-10-13", refs := [{ act := "Portaria 354/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2015-10-13", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2015-10-13", refs := [] }
] }

/-- Portaria 355/2015: Portaria n.º 355/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259043 : Act := { key := "Portaria 355/2015", title := "Portaria n.º 355/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2015-10-14", refs := [{ act := "DL 187/2015", art := "4", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2015-10-14", refs := [{ act := "Portaria 355/2015", art := "5", sub := "", ctx := "anexo" }, { act := "Portaria 355/2015", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2015-10-14", refs := [{ act := "Lei 35/2014", art := "46", sub := "", ctx := "" }, { act := "Portaria 355/2015", art := "6", sub := "n3", ctx := "anexo" }, { act := "Portaria 355/2015", art := "4", sub := "n2", ctx := "anexo" }] }
] }

/-- Portaria 356/2015: Portaria n.º 356/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259044 : Act := { key := "Portaria 356/2015", title := "Portaria n.º 356/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] }
] }

/-- Portaria 357/2015: Portaria n.º 357/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259045 : Act := { key := "Portaria 357/2015", title := "Portaria n.º 357/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-14", refs := [{ act := "Portaria 357/2015", art := "3", sub := "", ctx := "decreto" }, { act := "Portaria 357/2015", art := "4", sub := "", ctx := "decreto" }, { act := "Portaria 357/2015", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-14", refs := [{ act := "Portaria 357/2015", art := "6", sub := "n2", ctx := "decreto" }, { act := "Portaria 357/2015", art := "6", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-14", refs := [] }
] }

/-- Portaria 358/2015: Portaria n.º 358/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259046 : Act := { key := "Portaria 358/2015", title := "Portaria n.º 358/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-14", refs := [] }
] }

/-- Portaria 359/2015: Portaria n.º 359/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259047 : Act := { key := "Portaria 359/2015", title := "Portaria n.º 359/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-14", refs := [] }
] }

/-- DL 237/2015: Decreto-Lei n.º 237/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259048 : Act := { key := "DL 237/2015", title := "Decreto-Lei n.º 237/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-14", refs := [{ act := "DL 237/2015", art := "6", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-14", refs := [] }
] }

/-- DL 238/2015: Decreto-Lei n.º 238/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259049 : Act := { key := "DL 238/2015", title := "Decreto-Lei n.º 238/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-14", refs := [{ act := "DL 238/2015", art := "3", sub := "", ctx := "decreto" }, { act := "DL 238/2015", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-14", refs := [{ act := "DL 238/2015", art := "4", sub := "n1", ctx := "decreto" }, { act := "DL 238/2015", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-14", refs := [] }
] }

/-- DL 239/2015: Decreto-Lei n.º 239/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14. -/
def a259050 : Act := { key := "DL 239/2015", title := "Decreto-Lei n.º 239/2015 - Diário da República n.º 201/2015, Série I de 2015-10-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-14", refs := [] }
] }

/-- Portaria 360/2015: Portaria n.º 360/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15. -/
def a259051 : Act := { key := "Portaria 360/2015", title := "Portaria n.º 360/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-15", refs := [{ act := "Portaria 360/2015", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 166/2008", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-15", refs := [] }
] }

/-- Portaria 361/2015: Portaria n.º 361/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15. -/
def a259052 : Act := { key := "Portaria 361/2015", title := "Portaria n.º 361/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 246/2007", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-15", refs := [{ act := "Portaria 361/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-15", refs := [{ act := "Portaria 361/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 246/2007", art := "9", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-15", refs := [] }
] }

/-- Portaria 362/2015: Portaria n.º 362/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15. -/
def a259053 : Act := { key := "Portaria 362/2015", title := "Portaria n.º 362/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-15", refs := [] }
] }

/-- DL 241/2015: Decreto-Lei n.º 241/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15. -/
def a259054 : Act := { key := "DL 241/2015", title := "Decreto-Lei n.º 241/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2015-10-15", refs := [] }
] }

/-- DL 242/2015: Decreto-Lei n.º 242/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15. -/
def a259055 : Act := { key := "DL 242/2015", title := "Decreto-Lei n.º 242/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 142/2008", art := "43", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "9-A", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 242/2015", art := "21", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 242/2015", art := "11", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 242/2015", art := "12", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 80/2015", art := "25", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "23-A", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "23-B", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 242/2015", art := "27", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2015-10-15", refs := [{ act := "Lei 50/2006", art := "18", sub := "", ctx := "" }, { act := "Lei 50/2006", art := "19", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2015-10-15", refs := [{ act := "Lei 50/2006", art := "20", sub := "", ctx := "" }, { act := "DL 242/2015", art := "2", sub := "n2", ctx := "anexo" }, { act := "Lei 50/2006", art := "40-A", sub := "", ctx := "" }, { act := "Lei 50/2006", art := "40-D", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 242/2015", art := "43", sub := "n1/a", ctx := "anexo" }, { act := "DL 242/2015", art := "43", sub := "n1/d", ctx := "anexo" }, { act := "DL 242/2015", art := "43", sub := "n1/f", ctx := "anexo" }, { act := "DL 242/2015", art := "43", sub := "n1/i", ctx := "anexo" }] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "2015-10-15", refs := [{ act := "Lei 50/2006", art := "38", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "2015-10-15", refs := [{ act := "DL 242/2015", art := "13", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "2015-10-15", refs := [] }
] }

/-- Portaria 363/2015: Portaria n.º 363/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15. -/
def a259056 : Act := { key := "Portaria 363/2015", title := "Portaria n.º 363/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-15", refs := [] }
] }

/-- Portaria 364/2015: Portaria n.º 364/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15. -/
def a259057 : Act := { key := "Portaria 364/2015", title := "Portaria n.º 364/2015 - Diário da República n.º 202/2015, Série I de 2015-10-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-15", refs := [] }
] }

/-- Portaria 365/2015: Portaria n.º 365/2015 - Diário da República n.º 203/2015, Série I de 2015-10-16. -/
def a259058 : Act := { key := "Portaria 365/2015", title := "Portaria n.º 365/2015 - Diário da República n.º 203/2015, Série I de 2015-10-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-16", refs := [{ act := "Lei 37/2014", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-16", refs := [{ act := "Portaria 365/2015", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-16", refs := [{ act := "Portaria 365/2015", art := "6", sub := "", ctx := "decreto" }, { act := "Portaria 365/2015", art := "8", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-10-16", refs := [{ act := "DL 38/2015", art := "3", sub := "n8", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2015-10-16", refs := [] }
] }

/-- Portaria 366/2015: Portaria n.º 366/2015 - Diário da República n.º 203/2015, Série I de 2015-10-16. -/
def a259059 : Act := { key := "Portaria 366/2015", title := "Portaria n.º 366/2015 - Diário da República n.º 203/2015, Série I de 2015-10-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-16", refs := [{ act := "Lei 82-E/2014", art := "57", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-16", refs := [] }
] }

/-- Portaria 367/2015: Portaria n.º 367/2015 - Diário da República n.º 203/2015, Série I de 2015-10-16. -/
def a259060 : Act := { key := "Portaria 367/2015", title := "Portaria n.º 367/2015 - Diário da República n.º 203/2015, Série I de 2015-10-16.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-16", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-16", refs := [{ act := "DL 382/1999", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-16", refs := [{ act := "Portaria 367/2015", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "n2", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-16", refs := [{ act := "Portaria 367/2015", art := "1", sub := "", ctx := "decreto" }, { act := "DL 382/1999", art := "6", sub := "n4", ctx := "" }, { act := "DL 382/1999", art := "6", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-16", refs := [{ act := "Portaria 367/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-16", refs := [] }
] }

/-- DL 244/2015: Decreto-Lei n.º 244/2015 - Diário da República n.º 204/2015, Série I de 2015-10-19. -/
def a259061 : Act := { key := "DL 244/2015", title := "Decreto-Lei n.º 244/2015 - Diário da República n.º 204/2015, Série I de 2015-10-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "12-A", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "24", sub := "n1", ctx := "anexo" }, { act := "DL 244/2015", art := "34", sub := "n1", ctx := "anexo" }, { act := "DL 244/2015", art := "34", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-B", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "12-C", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "13", sub := "a", ctx := "anexo" }, { act := "DL 244/2015", art := "13", sub := "e", ctx := "anexo" }] },
    { ctx := "anexo", label := "12-D", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "24-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "13-A", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "12-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 4/2015", art := "116", sub := "n2", ctx := "" }, { act := "DL 135/1999", art := "28-A", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "12-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "15", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "12-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "15", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "12-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "15", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "12-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "15", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "23-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "19", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "20", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "21-A", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "13-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21-B", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "38", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21-C", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "13-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "23-A", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "23-B", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "34-A", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "24-A", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "24-B", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "21-B", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "24-C", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "13", sub := "a", ctx := "anexo" }, { act := "DL 244/2015", art := "13", sub := "e", ctx := "anexo" }] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "24", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "12-A", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "34-A", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "3", sub := "b", ctx := "anexo" }, { act := "DL 244/2015", art := "3", sub := "o", ctx := "anexo" }, { act := "DL 244/2015", art := "3", sub := "p", ctx := "anexo" }] },
    { ctx := "anexo", label := "34-B", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "32", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "40-A", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "40-B", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 244/2015", art := "12-A", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "12-B", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "12-C", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "13-A", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "20", sub := "", ctx := "anexo" }, { act := "DL 244/2015", art := "21-C", sub := "n2", ctx := "anexo" }, { act := "DL 244/2015", art := "24-C", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "40-C", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 433/1982", art := "21", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "40-D", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "40-E", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "40-F", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2015-10-19", refs := [] }
] }

/-- Portaria 368/2015: Portaria n.º 368/2015 - Diário da República n.º 204/2015, Série I de 2015-10-19. -/
def a259062 : Act := { key := "Portaria 368/2015", title := "Portaria n.º 368/2015 - Diário da República n.º 204/2015, Série I de 2015-10-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 151-B/2013", art := "2", sub := "a", ctx := "" }, { act := "DL 151-B/2013", art := "16", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 151-B/2013", art := "2", sub := "a", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-19", refs := [{ act := "DL 151-B/2013", art := "27", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-19", refs := [{ act := "Portaria 368/2015", art := "3", sub := "n6", ctx := "decreto" }, { act := "Portaria 368/2015", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-19", refs := [] }
] }

/-- Portaria 369/2015: Portaria n.º 369/2015 - Diário da República n.º 204/2015, Série I de 2015-10-19. -/
def a259063 : Act := { key := "Portaria 369/2015", title := "Portaria n.º 369/2015 - Diário da República n.º 204/2015, Série I de 2015-10-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-19", refs := [] }
] }

/-- Portaria 370/2015: Portaria n.º 370/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20. -/
def a259065 : Act := { key := "Portaria 370/2015", title := "Portaria n.º 370/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-20", refs := [{ act := "DL 8/2007", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-20", refs := [{ act := "DL 8/2007", art := "2", sub := "n1", ctx := "" }, { act := "DL 8/2007", art := "2", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 370/2015", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-20", refs := [{ act := "DL 158/2009", art := "4", sub := "n1", ctx := "" }, { act := "DL 403/1986", art := "42", sub := "n2", ctx := "" }, { act := "DL 158/2009", art := "4", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-20", refs := [{ act := "DL 8/2007", art := "2", sub := "n1/c", ctx := "" }, { act := "DL 8/2007", art := "2", sub := "n1/f", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-20", refs := [{ act := "DL 8/2007", art := "2", sub := "n1/d", ctx := "" }, { act := "DL 8/2007", art := "2", sub := "n1/e", ctx := "" }, { act := "DL 8/2007", art := "2", sub := "n1/f", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-20", refs := [] }
] }

/-- Portaria 371/2015: Portaria n.º 371/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20. -/
def a259066 : Act := { key := "Portaria 371/2015", title := "Portaria n.º 371/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Lei 82-E/2014", art := "119", sub := "n12", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-20", refs := [] }
] }

/-- Portaria 372/2015: Portaria n.º 372/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20. -/
def a259067 : Act := { key := "Portaria 372/2015", title := "Portaria n.º 372/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Lei 82-E/2014", art := "60", sub := "n3", ctx := "" }, { act := "Lei 82-E/2014", art := "60", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Lei 82-E/2014", art := "60", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 372/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-20", refs := [] }
] }

/-- DL 245/2015: Decreto-Lei n.º 245/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20. -/
def a259068 : Act := { key := "DL 245/2015", title := "Decreto-Lei n.º 245/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-20", refs := [] }
] }

/-- Portaria 374/2015: Portaria n.º 374/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20. -/
def a259069 : Act := { key := "Portaria 374/2015", title := "Portaria n.º 374/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 25/2015", art := "17", sub := "n4", ctx := "" }, { act := "Portaria 50/2015", art := "25", sub := "n5", ctx := "" }, { act := "Portaria 50/2015", art := "32", sub := "n5", ctx := "" }, { act := "Portaria 50/2015", art := "45", sub := "n4", ctx := "" }, { act := "Portaria 50/2015", art := "51", sub := "n4", ctx := "" }, { act := "Portaria 50/2015", art := "70", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-20", refs := [] }
] }

/-- Portaria 375/2015: Portaria n.º 375/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20. -/
def a259070 : Act := { key := "Portaria 375/2015", title := "Portaria n.º 375/2015 - Diário da República n.º 205/2015, Série I de 2015-10-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 375/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 375/2015", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 375/2015", art := "8", sub := "", ctx := "decreto" }, { act := "Portaria 375/2015", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 375/2015", art := "6", sub := "n2/g", ctx := "decreto" }, { act := "Portaria 375/2015", art := "4", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 375/2015", art := "6", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 375/2015", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2015-10-20", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2015-10-20", refs := [{ act := "Portaria 375/2015", art := "4", sub := "n5", ctx := "decreto" }, { act := "Portaria 375/2015", art := "6", sub := "n4", ctx := "decreto" }] }
] }

/-- Portaria 376/2015: Portaria n.º 376/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21. -/
def a259071 : Act := { key := "Portaria 376/2015", title := "Portaria n.º 376/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-21", refs := [{ act := "Lei 73/2013", art := "39", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-21", refs := [] }
] }

/-- Decreto 19/2015: Decreto n.º 19/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21. -/
def a259072 : Act := { key := "Decreto 19/2015", title := "Decreto n.º 19/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-21", refs := [{ act := "Decreto 19/2015", art := "3", sub := "n1", ctx := "decreto" }, { act := "Decreto 19/2015", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 19/2015", art := "3", sub := "n7", ctx := "decreto" }, { act := "Decreto 19/2015", art := "3", sub := "n8", ctx := "decreto" }, { act := "Decreto 19/2015", art := "17", sub := "", ctx := "decreto" }, { act := "Decreto 19/2015", art := "3", sub := "n9", ctx := "decreto" }, { act := "Decreto 19/2015", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-21", refs := [] }
] }

/-- Decreto 20/2015: Decreto n.º 20/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21. -/
def a259073 : Act := { key := "Decreto 20/2015", title := "Decreto n.º 20/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-21", refs := [{ act := "Decreto 20/2015", art := "4", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2015-10-21", refs := [{ act := "Decreto 20/2015", art := "20", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2015-10-21", refs := [] }
] }

/-- Portaria 377/2015: Portaria n.º 377/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21. -/
def a259074 : Act := { key := "Portaria 377/2015", title := "Portaria n.º 377/2015 - Diário da República n.º 206/2015, Série I de 2015-10-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-21", refs := [] }
] }

/-- DL 246-A/2015: Decreto-Lei n.º 246-A/2015 - Diário da República n.º 206/2015, 1º Suplemento, Série I de 2015-10-21. -/
def a259075 : Act := { key := "DL 246-A/2015", title := "Decreto-Lei n.º 246-A/2015 - Diário da República n.º 206/2015, 1º Suplemento, Série I de 2015-10-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-21", refs := [] }
] }

/-- Portaria 378/2015: Portaria n.º 378/2015 - Diário da República n.º 207/2015, Série I de 2015-10-22. -/
def a259076 : Act := { key := "Portaria 378/2015", title := "Portaria n.º 378/2015 - Diário da República n.º 207/2015, Série I de 2015-10-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Lei 82-E/2014", art := "10-A", sub := "n5", ctx := "" }, { act := "Lei 82-E/2014", art := "10-A", sub := "n6", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Lei 82-E/2014", art := "10-A", sub := "n3/b", ctx := "" }, { act := "Lei 82-E/2014", art := "10-A", sub := "n3/c", ctx := "" }, { act := "Lei 82-E/2014", art := "60", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Lei 82-E/2014", art := "10-A", sub := "n5", ctx := "" }, { act := "Lei 82-E/2014", art := "10-A", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Portaria 378/2015", art := "3", sub := "", ctx := "decreto" }, { act := "Lei 82-E/2014", art := "10-A", sub := "n3/b", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Lei 82-E/2014", art := "10-A", sub := "n3/b", ctx := "" }, { act := "Lei 82-E/2014", art := "10-A", sub := "n3/c", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Lei 82-E/2014", art := "10-A", sub := "n7", ctx := "" }, { act := "Lei 82-E/2014", art := "10-A", sub := "n9", ctx := "" }, { act := "DL 433/1999", art := "200", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2015-10-22", refs := [] }
] }

/-- Portaria 379/2015: Portaria n.º 379/2015 - Diário da República n.º 207/2015, Série I de 2015-10-22. -/
def a259077 : Act := { key := "Portaria 379/2015", title := "Portaria n.º 379/2015 - Diário da República n.º 207/2015, Série I de 2015-10-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Portaria 379/2015", art := "2", sub := "n1/a", ctx := "anexo" }, { act := "Portaria 379/2015", art := "4", sub := "n2", ctx := "anexo" }, { act := "Portaria 379/2015", art := "14", sub := "n2", ctx := "anexo" }, { act := "Portaria 379/2015", art := "15", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Portaria 379/2015", art := "14", sub := "n2", ctx := "anexo" }, { act := "Portaria 379/2015", art := "15", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Portaria 379/2015", art := "9", sub := "", ctx := "anexo" }, { act := "Portaria 379/2015", art := "10", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2015-10-22", refs := [{ act := "Portaria 379/2015", art := "9", sub := "", ctx := "anexo" }, { act := "Portaria 379/2015", art := "10", sub := "", ctx := "anexo" }] }
] }

/-- Portaria 379-A/2015: Portaria n.º 379-A/2015 - Diário da República n.º 207/2015, 2º Suplemento, Série I de 2015-10-22. -/
def a259078 : Act := { key := "Portaria 379-A/2015", title := "Portaria n.º 379-A/2015 - Diário da República n.º 207/2015, 2º Suplemento, Série I de 2015-10-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-22", refs := [] }
] }

/-- Decreto 21/2015: Decreto n.º 21/2015 - Diário da República n.º 208/2015, Série I de 2015-10-23. -/
def a259079 : Act := { key := "Decreto 21/2015", title := "Decreto n.º 21/2015 - Diário da República n.º 208/2015, Série I de 2015-10-23.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "2015-10-23", refs := [] }
] }

/-- Portaria 380/2015: Portaria n.º 380/2015 - Diário da República n.º 208/2015, Série I de 2015-10-23. -/
def a259081 : Act := { key := "Portaria 380/2015", title := "Portaria n.º 380/2015 - Diário da República n.º 208/2015, Série I de 2015-10-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-23", refs := [{ act := "Lei 3/2015", art := "3", sub := "n2/a", ctx := "" }, { act := "Lei 3/2015", art := "3", sub := "n2/b", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2015-10-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2015-10-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2015-10-23", refs := [] }
] }

/-- Portaria 382/2015: Portaria n.º 382/2015 - Diário da República n.º 209/2015, Série I de 2015-10-26. -/
def a259082 : Act := { key := "Portaria 382/2015", title := "Portaria n.º 382/2015 - Diário da República n.º 209/2015, Série I de 2015-10-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2015-10-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2015-10-26", refs := [] }
] }

/-- Portaria 383/2015: Portaria n.º 383/2015 - Diário da República n.º 209/2015, Série I de 2015-10-26. -/
def a259083 : Act := { key := "Portaria 383/2015", title := "Portaria n.º 383/2015 - Diário da República n.º 209/2015, Série I de 2015-10-26.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2015-10-26", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2015-10-26", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2015-10-26", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2015-10-26", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2015-10-26", refs := [] }
] }

end PtLaw.Acts