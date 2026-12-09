import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 214/1978: Decreto-Lei n.º 214/78 - Diário da República n.º 175/1978, Série I de 1978-08-01. -/
def a128246 : Act := { key := "DL 214/1978", title := "Decreto-Lei n.º 214/78 - Diário da República n.º 175/1978, Série I de 1978-08-01.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1978-08-01", refs := [] }
] }

/-- DL 217/1978: Decreto-Lei n.º 217/78 - Diário da República n.º 176/1978, Série I de 1978-08-02. -/
def a128250 : Act := { key := "DL 217/1978", title := "Decreto-Lei n.º 217/78 - Diário da República n.º 176/1978, Série I de 1978-08-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-02", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1978-08-02", refs := [] }
] }

/-- DL 215/1978: Decreto-Lei n.º 215/78 - Diário da República n.º 176/1978, Série I de 1978-08-02. -/
def a128253 : Act := { key := "DL 215/1978", title := "Decreto-Lei n.º 215/78 - Diário da República n.º 176/1978, Série I de 1978-08-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-02", refs := [] }
] }

/-- DL 216/1978: Decreto-Lei n.º 216/78 - Diário da República n.º 176/1978, Série I de 1978-08-02. -/
def a128254 : Act := { key := "DL 216/1978", title := "Decreto-Lei n.º 216/78 - Diário da República n.º 176/1978, Série I de 1978-08-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-02", refs := [] }
] }

/-- DL 221/1978: Decreto-Lei n.º 221/78 - Diário da República n.º 177/1978, Série I de 1978-08-03. -/
def a128258 : Act := { key := "DL 221/1978", title := "Decreto-Lei n.º 221/78 - Diário da República n.º 177/1978, Série I de 1978-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-03", refs := [{ act := "DL 221/1978", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1978-08-03", refs := [{ act := "DL 221/1978", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 221/1978", art := "3", sub := "n2", ctx := "decreto" }, { act := "DL 221/1978", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1978-08-03", refs := [] }
] }

/-- Decreto 77/1978: Decreto n.º 77/78 - Diário da República n.º 177/1978, Série I de 1978-08-03. -/
def a128259 : Act := { key := "Decreto 77/1978", title := "Decreto n.º 77/78 - Diário da República n.º 177/1978, Série I de 1978-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-03", refs := [] }
] }

/-- Decreto 78/1978: Decreto n.º 78/78 - Diário da República n.º 177/1978, Série I de 1978-08-03. -/
def a128260 : Act := { key := "Decreto 78/1978", title := "Decreto n.º 78/78 - Diário da República n.º 177/1978, Série I de 1978-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-03", refs := [{ act := "Decreto 78/1978", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-03", refs := [{ act := "Decreto 78/1978", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 78/1978", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-03", refs := [] }
] }

/-- DL 223/1978: Decreto-Lei n.º 223/78 - Diário da República n.º 177/1978, Série I de 1978-08-03. -/
def a128261 : Act := { key := "DL 223/1978", title := "Decreto-Lei n.º 223/78 - Diário da República n.º 177/1978, Série I de 1978-08-03.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1978-08-03", refs := [] }
] }

/-- DL 218/1978: Decreto-Lei n.º 218/78 - Diário da República n.º 177/1978, Série I de 1978-08-03. -/
def a128262 : Act := { key := "DL 218/1978", title := "Decreto-Lei n.º 218/78 - Diário da República n.º 177/1978, Série I de 1978-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-03", refs := [] }
] }

/-- DL 220/1978: Decreto-Lei n.º 220/78 - Diário da República n.º 177/1978, Série I de 1978-08-03. -/
def a128264 : Act := { key := "DL 220/1978", title := "Decreto-Lei n.º 220/78 - Diário da República n.º 177/1978, Série I de 1978-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-03", refs := [] }
] }

/-- DL 222/1978: Decreto-Lei n.º 222/78 - Diário da República n.º 177/1978, Série I de 1978-08-03. -/
def a128266 : Act := { key := "DL 222/1978", title := "Decreto-Lei n.º 222/78 - Diário da República n.º 177/1978, Série I de 1978-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-03", refs := [] }
] }

/-- DL 225-A/1978: Decreto-Lei n.º 225-A/78 - Diário da República n.º 178/1978, 1º Suplemento, Série I de 1978-08-04. -/
def a128267 : Act := { key := "DL 225-A/1978", title := "Decreto-Lei n.º 225-A/78 - Diário da República n.º 178/1978, 1º Suplemento, Série I de 1978-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-04", refs := [] }
] }

/-- DL 225-B/1978: Decreto-Lei n.º 225-B/78 - Diário da República n.º 178/1978, 1º Suplemento, Série I de 1978-08-04. -/
def a128268 : Act := { key := "DL 225-B/1978", title := "Decreto-Lei n.º 225-B/78 - Diário da República n.º 178/1978, 1º Suplemento, Série I de 1978-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-04", refs := [{ act := "DL 48515/1968", art := "11", sub := "", ctx := "" }] }
] }

/-- Decreto 79/1978: Decreto n.º 79/78 - Diário da República n.º 178/1978, Série I de 1978-08-04. -/
def a128271 : Act := { key := "Decreto 79/1978", title := "Decreto n.º 79/78 - Diário da República n.º 178/1978, Série I de 1978-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-04", refs := [{ act := "Decreto 79/1978", art := "7", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1978-08-04", refs := [{ act := "Decreto 79/1978", art := "5", sub := "n3/d", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1978-08-04", refs := [] }
] }

/-- DL 225/1978: Decreto-Lei n.º 225/78 - Diário da República n.º 178/1978, Série I de 1978-08-04. -/
def a128272 : Act := { key := "DL 225/1978", title := "Decreto-Lei n.º 225/78 - Diário da República n.º 178/1978, Série I de 1978-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-04", refs := [] }
] }

/-- DL 224/1978: Decreto-Lei n.º 224/78 - Diário da República n.º 178/1978, Série I de 1978-08-04. -/
def a128273 : Act := { key := "DL 224/1978", title := "Decreto-Lei n.º 224/78 - Diário da República n.º 178/1978, Série I de 1978-08-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1978-08-04", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1978-08-04", refs := [] }
] }

/-- DL 226/1978: Decreto-Lei n.º 226/78 - Diário da República n.º 179/1978, Série I de 1978-08-05. -/
def a128287 : Act := { key := "DL 226/1978", title := "Decreto-Lei n.º 226/78 - Diário da República n.º 179/1978, Série I de 1978-08-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-05", refs := [{ act := "DL 226/1978", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1978-08-05", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1978-08-05", refs := [{ act := "DL 226/1978", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Portaria 442/1978: Portaria n.º 442/78 - Diário da República n.º 180/1978, Série I de 1978-08-07. -/
def a128291 : Act := { key := "Portaria 442/1978", title := "Portaria n.º 442/78 - Diário da República n.º 180/1978, Série I de 1978-08-07.", articles := [
    { ctx := "decreto", label := "146", status := .inForce, vigor := "1978-08-07", refs := [] }
] }

/-- Portaria 446/1978: Portaria n.º 446/78 - Diário da República n.º 181/1978, Série I de 1978-08-08. -/
def a128307 : Act := { key := "Portaria 446/1978", title := "Portaria n.º 446/78 - Diário da República n.º 181/1978, Série I de 1978-08-08.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-08", refs := [{ act := "Portaria 446/1978", art := "2", sub := "n1/d", ctx := "decreto" }, { act := "Portaria 446/1978", art := "2", sub := "n1/e", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-08", refs := [{ act := "Portaria 446/1978", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1978-08-08", refs := [{ act := "Portaria 446/1978", art := "24", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1978-08-08", refs := [{ act := "Portaria 446/1978", art := "15", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1978-08-08", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1978-08-08", refs := [] }
] }

/-- DR 28/1978: Decreto Regulamentar n.º 28/78 - Diário da República n.º 182/1978, Série I de 1978-08-09. -/
def a128310 : Act := { key := "DR 28/1978", title := "Decreto Regulamentar n.º 28/78 - Diário da República n.º 182/1978, Série I de 1978-08-09.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-09", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-09", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-09", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-09", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-09", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-09", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1978-08-09", refs := [] }
] }

/-- DL 227/1978: Decreto-Lei n.º 227/78 - Diário da República n.º 183/1978, Série I de 1978-08-10. -/
def a128320 : Act := { key := "DL 227/1978", title := "Decreto-Lei n.º 227/78 - Diário da República n.º 183/1978, Série I de 1978-08-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-10", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1978-08-10", refs := [{ act := "DL 190/1975", art := "22", sub := "", ctx := "" }, { act := "DL 227/1978", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-10", refs := [] }
] }

/-- Decreto 80/1978: Decreto n.º 80/78 - Diário da República n.º 183/1978, Série I de 1978-08-10. -/
def a128327 : Act := { key := "Decreto 80/1978", title := "Decreto n.º 80/78 - Diário da República n.º 183/1978, Série I de 1978-08-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-10", refs := [{ act := "Decreto 80/1978", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-10", refs := [{ act := "Decreto 80/1978", art := "2", sub := "", ctx := "decreto" }, { act := "Decreto 80/1978", art := "3", sub := "", ctx := "decreto" }, { act := "Decreto 80/1978", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 80/1978", art := "5", sub := "", ctx := "decreto" }, { act := "Decreto 80/1978", art := "6", sub := "", ctx := "decreto" }, { act := "Decreto 80/1978", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-10", refs := [{ act := "Decreto 80/1978", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- DL 229/1978: Decreto-Lei n.º 229/78 - Diário da República n.º 184/1978, Série I de 1978-08-11. -/
def a128330 : Act := { key := "DL 229/1978", title := "Decreto-Lei n.º 229/78 - Diário da República n.º 184/1978, Série I de 1978-08-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-11", refs := [] }
] }

/-- DRg 12/1978/A: Decreto Regional n.º 12/78/A - Diário da República n.º 184/1978, Série I de 1978-08-11. -/
def a128331 : Act := { key := "DRg 12/1978/A", title := "Decreto Regional n.º 12/78/A - Diário da República n.º 184/1978, Série I de 1978-08-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1978-08-11", refs := [{ act := "DL 47344/1966", art := "747", sub := "n1/a", ctx := "" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1978-08-11", refs := [{ act := "DRg 12/1978/A", art := "2", sub := "n1", ctx := "decreto" }] }
] }

/-- DL 228/1978: Decreto-Lei n.º 228/78 - Diário da República n.º 184/1978, Série I de 1978-08-11. -/
def a128335 : Act := { key := "DL 228/1978", title := "Decreto-Lei n.º 228/78 - Diário da República n.º 184/1978, Série I de 1978-08-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-11", refs := [] }
] }

/-- DL 230/1978: Decreto-Lei n.º 230/78 - Diário da República n.º 185/1978, Série I de 1978-08-12. -/
def a128343 : Act := { key := "DL 230/1978", title := "Decreto-Lei n.º 230/78 - Diário da República n.º 185/1978, Série I de 1978-08-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-12", refs := [] }
] }

/-- DL 231/1978: Decreto-Lei n.º 231/78 - Diário da República n.º 187/1978, Série I de 1978-08-16. -/
def a128362 : Act := { key := "DL 231/1978", title := "Decreto-Lei n.º 231/78 - Diário da República n.º 187/1978, Série I de 1978-08-16.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-16", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-16", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-16", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-16", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-16", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-16", refs := [] }
] }

/-- DL 235/1978: Decreto-Lei n.º 235/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128370 : Act := { key := "DL 235/1978", title := "Decreto-Lei n.º 235/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-17", refs := [] }
] }

/-- DL 238/1978: Decreto-Lei n.º 238/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128371 : Act := { key := "DL 238/1978", title := "Decreto-Lei n.º 238/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-17", refs := [{ act := "DL 238/1978", art := "1", sub := "", ctx := "decreto" }, { act := "DL 238/1978", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- DL 234/1978: Decreto-Lei n.º 234/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128372 : Act := { key := "DL 234/1978", title := "Decreto-Lei n.º 234/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1978-08-17", refs := [] }
] }

/-- DL 239/1978: Decreto-Lei n.º 239/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128373 : Act := { key := "DL 239/1978", title := "Decreto-Lei n.º 239/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-17", refs := [{ act := "DL 239/1978", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-17", refs := [{ act := "DL 239/1978", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-17", refs := [{ act := "DL 239/1978", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-17", refs := [] }
] }

/-- DL 232/1978: Decreto-Lei n.º 232/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128375 : Act := { key := "DL 232/1978", title := "Decreto-Lei n.º 232/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-17", refs := [] }
] }

/-- DL 233/1978: Decreto-Lei n.º 233/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128378 : Act := { key := "DL 233/1978", title := "Decreto-Lei n.º 233/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-17", refs := [] }
] }

/-- DL 236/1978: Decreto-Lei n.º 236/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128379 : Act := { key := "DL 236/1978", title := "Decreto-Lei n.º 236/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-17", refs := [] }
] }

/-- DL 237/1978: Decreto-Lei n.º 237/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128380 : Act := { key := "DL 237/1978", title := "Decreto-Lei n.º 237/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-17", refs := [{ act := "DL 237/1978", art := "1", sub := "", ctx := "decreto" }, { act := "DL 237/1978", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- DL 240/1978: Decreto-Lei n.º 240/78 - Diário da República n.º 188/1978, Série I de 1978-08-17. -/
def a128382 : Act := { key := "DL 240/1978", title := "Decreto-Lei n.º 240/78 - Diário da República n.º 188/1978, Série I de 1978-08-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-17", refs := [] }
] }

/-- DL 241/1978: Decreto-Lei n.º 241/78 - Diário da República n.º 189/1978, Série I de 1978-08-18. -/
def a128401 : Act := { key := "DL 241/1978", title := "Decreto-Lei n.º 241/78 - Diário da República n.º 189/1978, Série I de 1978-08-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-18", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-18", refs := [] }
] }

/-- DL 243/1978: Decreto-Lei n.º 243/78 - Diário da República n.º 190/1978, Série I de 1978-08-19. -/
def a128405 : Act := { key := "DL 243/1978", title := "Decreto-Lei n.º 243/78 - Diário da República n.º 190/1978, Série I de 1978-08-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-19", refs := [{ act := "DL 243/1978", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-19", refs := [{ act := "DL 318-B/1976", art := "49", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-19", refs := [] }
] }

/-- DL 242/1978: Decreto-Lei n.º 242/78 - Diário da República n.º 190/1978, Série I de 1978-08-19. -/
def a128406 : Act := { key := "DL 242/1978", title := "Decreto-Lei n.º 242/78 - Diário da República n.º 190/1978, Série I de 1978-08-19.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1978-08-19", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1978-08-19", refs := [] }
] }

/-- DL 244/1978: Decreto-Lei n.º 244/78 - Diário da República n.º 191/1978, Série I de 1978-08-21. -/
def a128411 : Act := { key := "DL 244/1978", title := "Decreto-Lei n.º 244/78 - Diário da República n.º 191/1978, Série I de 1978-08-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-21", refs := [{ act := "DL 244/1978", art := "1", sub := "", ctx := "decreto" }, { act := "DL 244/1978", art := "2", sub := "", ctx := "decreto" }] }
] }

/-- DL 247/1978: Decreto-Lei n.º 247/78 - Diário da República n.º 192/1978, Série I de 1978-08-22. -/
def a128413 : Act := { key := "DL 247/1978", title := "Decreto-Lei n.º 247/78 - Diário da República n.º 192/1978, Série I de 1978-08-22.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1978-08-22", refs := [] }
] }

/-- DRg 27/1978/M: Decreto Regional n.º 27/78/M - Diário da República n.º 192/1978, Série I de 1978-08-22. -/
def a128416 : Act := { key := "DRg 27/1978/M", title := "Decreto Regional n.º 27/78/M - Diário da República n.º 192/1978, Série I de 1978-08-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1978-08-22", refs := [{ act := "DRg 27/1978/M", art := "10", sub := "", ctx := "decreto" }, { act := "DL 224/1984", art := "13", sub := "n1", ctx := "" }, { act := "DL 289/1973", art := "27", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1978-08-22", refs := [] }
] }

/-- DL 245/1978: Decreto-Lei n.º 245/78 - Diário da República n.º 192/1978, Série I de 1978-08-22. -/
def a128419 : Act := { key := "DL 245/1978", title := "Decreto-Lei n.º 245/78 - Diário da República n.º 192/1978, Série I de 1978-08-22.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1978-08-22", refs := [] }
] }

/-- DL 246/1978: Decreto-Lei n.º 246/78 - Diário da República n.º 192/1978, Série I de 1978-08-22. -/
def a128420 : Act := { key := "DL 246/1978", title := "Decreto-Lei n.º 246/78 - Diário da República n.º 192/1978, Série I de 1978-08-22.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-22", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-22", refs := [] }
] }

/-- DL 251/1978: Decreto-Lei n.º 251/78 - Diário da República n.º 193/1978, 1º Suplemento, Série I de 1978-08-23. -/
def a128428 : Act := { key := "DL 251/1978", title := "Decreto-Lei n.º 251/78 - Diário da República n.º 193/1978, 1º Suplemento, Série I de 1978-08-23.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-23", refs := [] }
] }

/-- DL 250/1978: Decreto-Lei n.º 250/78 - Diário da República n.º 193/1978, Série I de 1978-08-23. -/
def a128429 : Act := { key := "DL 250/1978", title := "Decreto-Lei n.º 250/78 - Diário da República n.º 193/1978, Série I de 1978-08-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-23", refs := [{ act := "DL 250/1978", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-23", refs := [] }
] }

/-- Portaria 483/1978: Portaria n.º 483/78 - Diário da República n.º 193/1978, Série I de 1978-08-23. -/
def a128435 : Act := { key := "Portaria 483/1978", title := "Portaria n.º 483/78 - Diário da República n.º 193/1978, Série I de 1978-08-23.", articles := [
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1978-08-23", refs := [] }
] }

/-- DL 248/1978: Decreto-Lei n.º 248/78 - Diário da República n.º 193/1978, Série I de 1978-08-23. -/
def a128436 : Act := { key := "DL 248/1978", title := "Decreto-Lei n.º 248/78 - Diário da República n.º 193/1978, Série I de 1978-08-23.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-23", refs := [] }
] }

/-- DL 249/1978: Decreto-Lei n.º 249/78 - Diário da República n.º 193/1978, Série I de 1978-08-23. -/
def a128437 : Act := { key := "DL 249/1978", title := "Decreto-Lei n.º 249/78 - Diário da República n.º 193/1978, Série I de 1978-08-23.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1978-08-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-23", refs := [] }
] }

/-- DL 251-A/1978: Decreto-Lei n.º 251-A/78 - Diário da República n.º 194/1978, 1º Suplemento, Série I de 1978-08-24. -/
def a128448 : Act := { key := "DL 251-A/1978", title := "Decreto-Lei n.º 251-A/78 - Diário da República n.º 194/1978, 1º Suplemento, Série I de 1978-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1978-08-24", refs := [] }
] }

/-- DRg 28/1978/M: Decreto Regional n.º 28/78/M - Diário da República n.º 194/1978, Série I de 1978-08-24. -/
def a128449 : Act := { key := "DRg 28/1978/M", title := "Decreto Regional n.º 28/78/M - Diário da República n.º 194/1978, Série I de 1978-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1978-08-24", refs := [] }
] }

/-- DL 251-B/1978: Decreto-Lei n.º 251-B/78 - Diário da República n.º 194/1978, 1º Suplemento, Série I de 1978-08-24. -/
def a128452 : Act := { key := "DL 251-B/1978", title := "Decreto-Lei n.º 251-B/78 - Diário da República n.º 194/1978, 1º Suplemento, Série I de 1978-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1978-08-24", refs := [] }
] }

/-- Portaria 485/1978: Portaria n.º 485/78 - Diário da República n.º 194/1978, Série I de 1978-08-24. -/
def a128455 : Act := { key := "Portaria 485/1978", title := "Portaria n.º 485/78 - Diário da República n.º 194/1978, Série I de 1978-08-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1978-08-24", refs := [{ act := "Portaria 485/1978", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1978-08-24", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1978-08-24", refs := [] }
] }

/-- Decreto 81/1978: Decreto n.º 81/78 - Diário da República n.º 195/1978, Série I de 1978-08-25. -/
def a128459 : Act := { key := "Decreto 81/1978", title := "Decreto n.º 81/78 - Diário da República n.º 195/1978, Série I de 1978-08-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1978-08-25", refs := [{ act := "DL 346/1977", art := "41", sub := "n1", ctx := "" }] }
] }

/-- DL 253/1978: Decreto-Lei n.º 253/78 - Diário da República n.º 196/1978, Série I de 1978-08-26. -/
def a128470 : Act := { key := "DL 253/1978", title := "Decreto-Lei n.º 253/78 - Diário da República n.º 196/1978, Série I de 1978-08-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1978-08-26", refs := [] }
] }

/-- Decreto 82/1978: Decreto n.º 82/78 - Diário da República n.º 196/1978, Série I de 1978-08-26. -/
def a128471 : Act := { key := "Decreto 82/1978", title := "Decreto n.º 82/78 - Diário da República n.º 196/1978, Série I de 1978-08-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1978-08-26", refs := [] }
] }

/-- DL 252/1978: Decreto-Lei n.º 252/78 - Diário da República n.º 196/1978, Série I de 1978-08-26. -/
def a128472 : Act := { key := "DL 252/1978", title := "Decreto-Lei n.º 252/78 - Diário da República n.º 196/1978, Série I de 1978-08-26.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1978-08-26", refs := [] }
] }

/-- DL 255/1978: Decreto-Lei n.º 255/78 - Diário da República n.º 197/1978, Série I de 1978-08-28. -/
def a128475 : Act := { key := "DL 255/1978", title := "Decreto-Lei n.º 255/78 - Diário da República n.º 197/1978, Série I de 1978-08-28.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1978-08-28", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1978-08-28", refs := [] }
] }

/-- DL 256/1978: Decreto-Lei n.º 256/78 - Diário da República n.º 197/1978, Série I de 1978-08-28. -/
def a128478 : Act := { key := "DL 256/1978", title := "Decreto-Lei n.º 256/78 - Diário da República n.º 197/1978, Série I de 1978-08-28.", articles := [
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1978-08-28", refs := [] }
] }

/-- Decreto 84/1978: Decreto n.º 84/78 - Diário da República n.º 197/1978, Série I de 1978-08-28. -/
def a128479 : Act := { key := "Decreto 84/1978", title := "Decreto n.º 84/78 - Diário da República n.º 197/1978, Série I de 1978-08-28.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1978-08-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1978-08-28", refs := [] }
] }

end PtLaw.Acts