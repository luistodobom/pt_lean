import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- DL 605/1975: Decreto-Lei n.º 605/75 - Diário do Governo n.º 254/1975, Série I de 1975-11-03. -/
def a117499 : Act := { key := "DL 605/1975", title := "Decreto-Lei n.º 605/75 - Diário do Governo n.º 254/1975, Série I de 1975-11-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "385", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "386", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "387", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "388", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "389", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "390", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "391", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "392", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "393", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "394", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "474", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "475", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "476", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "477", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "479", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "481", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "482", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "485", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "486", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "487", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "488", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "489", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "492", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "499", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "502", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "503", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "504", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "505", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "506", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "508", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "509", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "510", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "511", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "512", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "518", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "519", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "520", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "521", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "524", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "525", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "527", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "535", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "269", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "270", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "271", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1975-11-03", refs := [] }
] }

/-- DL 606/1975: Decreto-Lei n.º 606/75 - Diário do Governo n.º 254/1975, Série I de 1975-11-03. -/
def a117500 : Act := { key := "DL 606/1975", title := "Decreto-Lei n.º 606/75 - Diário do Governo n.º 254/1975, Série I de 1975-11-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1975-11-03", refs := [] }
] }

/-- DL 606-A/1975: Decreto-Lei n.º 606-A/75 - Diário do Governo n.º 254/1975, 1º Suplemento, Série I de 1975-11-03. -/
def a117502 : Act := { key := "DL 606-A/1975", title := "Decreto-Lei n.º 606-A/75 - Diário do Governo n.º 254/1975, 1º Suplemento, Série I de 1975-11-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-03", refs := [] }
] }

/-- Portaria 636/1975: Portaria n.º 636/75 - Diário do Governo n.º 256/1975, Série I de 1975-11-05. -/
def a117513 : Act := { key := "Portaria 636/1975", title := "Portaria n.º 636/75 - Diário do Governo n.º 256/1975, Série I de 1975-11-05.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-05", refs := [{ act := "Portaria 636/1975", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-05", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-05", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1975-11-05", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1975-11-05", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1975-11-05", refs := [{ act := "Portaria 636/1975", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-05", refs := [{ act := "Portaria 636/1975", art := "7", sub := "", ctx := "decreto" }, { act := "Portaria 636/1975", art := "8", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 607/1975: Decreto n.º 607/75 - Diário do Governo n.º 257/1975, Série I de 1975-11-06. -/
def a117528 : Act := { key := "Decreto 607/1975", title := "Decreto n.º 607/75 - Diário do Governo n.º 257/1975, Série I de 1975-11-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-06", refs := [] },
    { ctx := "decreto", label := "441-A", status := .inForce, vigor := "1975-11-06", refs := [] },
    { ctx := "decreto", label := "441-B", status := .inForce, vigor := "1975-11-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-06", refs := [{ act := "Decreto 607/1975", art := "199", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 608/1975: Decreto n.º 608/75 - Diário do Governo n.º 257/1975, 1º Suplemento, Série I de 1975-11-06. -/
def a117535 : Act := { key := "Decreto 608/1975", title := "Decreto n.º 608/75 - Diário do Governo n.º 257/1975, 1º Suplemento, Série I de 1975-11-06.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1975-11-06", refs := [] }
] }

/-- DL 609-A/1975: Decreto-Lei n.º 609-A/75 - Diário do Governo n.º 259/1975, 1º Suplemento, Série I de 1975-11-08. -/
def a117552 : Act := { key := "DL 609-A/1975", title := "Decreto-Lei n.º 609-A/75 - Diário do Governo n.º 259/1975, 1º Suplemento, Série I de 1975-11-08.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1975-11-08", refs := [] }
] }

/-- Decreto 609/1975: Decreto n.º 609/75 - Diário do Governo n.º 259/1975, Série I de 1975-11-08. -/
def a117557 : Act := { key := "Decreto 609/1975", title := "Decreto n.º 609/75 - Diário do Governo n.º 259/1975, Série I de 1975-11-08.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-08", refs := [{ act := "Decreto 609/1975", art := "199", sub := "", ctx := "decreto" }] }
] }

/-- DL 611/1975: Decreto-Lei n.º 611/75 - Diário do Governo n.º 260/1975, Série I de 1975-11-10. -/
def a117569 : Act := { key := "DL 611/1975", title := "Decreto-Lei n.º 611/75 - Diário do Governo n.º 260/1975, Série I de 1975-11-10.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-10", refs := [] }
] }

/-- Portaria 656/1975: Portaria n.º 656/75 - Diário do Governo n.º 260/1975, Série I de 1975-11-10. -/
def a117570 : Act := { key := "Portaria 656/1975", title := "Portaria n.º 656/75 - Diário do Governo n.º 260/1975, Série I de 1975-11-10.", articles := [
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1975-11-10", refs := [{ act := "Lei 2135/1968", art := "69", sub := "n1", ctx := "" }] }
] }

/-- Decreto 610/1975: Decreto n.º 610/75 - Diário do Governo n.º 260/1975, Série I de 1975-11-10. -/
def a117572 : Act := { key := "Decreto 610/1975", title := "Decreto n.º 610/75 - Diário do Governo n.º 260/1975, Série I de 1975-11-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-10", refs := [{ act := "Decreto 610/1975", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-10", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1975-11-10", refs := [] }
] }

/-- DL 617/1975: Decreto-Lei n.º 617/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11. -/
def a117582 : Act := { key := "DL 617/1975", title := "Decreto-Lei n.º 617/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-11", refs := [] }
] }

/-- DL 618/1975: Decreto-Lei n.º 618/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11. -/
def a117583 : Act := { key := "DL 618/1975", title := "Decreto-Lei n.º 618/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-11", refs := [{ act := "DL 704/1974", art := "1", sub := "", ctx := "" }, { act := "DL 704/1974", art := "7", sub := "", ctx := "" }, { act := "DL 704/1974", art := "7", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-11", refs := [] }
] }

/-- Decreto 612/1975: Decreto n.º 612/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11. -/
def a117584 : Act := { key := "Decreto 612/1975", title := "Decreto n.º 612/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-11", refs := [{ act := "Decreto 612/1975", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1975-11-11", refs := [] }
] }

/-- DL 613/1975: Decreto-Lei n.º 613/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11. -/
def a117585 : Act := { key := "DL 613/1975", title := "Decreto-Lei n.º 613/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "97", status := .revoked, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-11", refs := [] }
] }

/-- DL 614/1975: Decreto-Lei n.º 614/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11. -/
def a117587 : Act := { key := "DL 614/1975", title := "Decreto-Lei n.º 614/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-11", refs := [] }
] }

/-- DL 615/1975: Decreto-Lei n.º 615/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11. -/
def a117588 : Act := { key := "DL 615/1975", title := "Decreto-Lei n.º 615/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-11", refs := [] }
] }

/-- DL 616/1975: Decreto-Lei n.º 616/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11. -/
def a117589 : Act := { key := "DL 616/1975", title := "Decreto-Lei n.º 616/75 - Diário do Governo n.º 261/1975, Série I de 1975-11-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-11", refs := [] }
] }

/-- DL 619/1975: Decreto-Lei n.º 619/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12. -/
def a117592 : Act := { key := "DL 619/1975", title := "Decreto-Lei n.º 619/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-12", refs := [] }
] }

/-- Lei 13/1975: Lei n.º 13/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12. -/
def a117593 : Act := { key := "Lei 13/1975", title := "Lei n.º 13/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-12", refs := [{ act := "Lei 8/1975", art := "13", sub := "n2", ctx := "" }] }
] }

/-- DL 620/1975: Decreto-Lei n.º 620/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12. -/
def a117594 : Act := { key := "DL 620/1975", title := "Decreto-Lei n.º 620/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-12", refs := [] }
] }

/-- Decreto 621/1975: Decreto n.º 621/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12. -/
def a117596 : Act := { key := "Decreto 621/1975", title := "Decreto n.º 621/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-12", refs := [{ act := "Decreto 621/1975", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1975-11-12", refs := [] }
] }

/-- Decreto 622/1975: Decreto n.º 622/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12. -/
def a117597 : Act := { key := "Decreto 622/1975", title := "Decreto n.º 622/75 - Diário do Governo n.º 262/1975, Série I de 1975-11-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "353", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "354", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "215-A", status := .inForce, vigor := "1975-11-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-12", refs := [{ act := "Decreto 622/1975", art := "21", sub := "", ctx := "decreto" }, { act := "Decreto 622/1975", art := "143", sub := "", ctx := "decreto" }, { act := "Decreto 622/1975", art := "192", sub := "", ctx := "decreto" }, { act := "Decreto 622/1975", art := "193", sub := "", ctx := "decreto" }, { act := "Decreto 622/1975", art := "193-A", sub := "", ctx := "decreto" }, { act := "Decreto 622/1975", art := "194-A", sub := "", ctx := "decreto" }, { act := "Decreto 622/1975", art := "199", sub := "", ctx := "decreto" }] }
] }

/-- DL 623/1975: Decreto-Lei n.º 623/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13. -/
def a117599 : Act := { key := "DL 623/1975", title := "Decreto-Lei n.º 623/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-13", refs := [] }
] }

/-- DL 624/1975: Decreto-Lei n.º 624/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13. -/
def a117600 : Act := { key := "DL 624/1975", title := "Decreto-Lei n.º 624/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1975-11-13", refs := [] }
] }

/-- DL 625/1975: Decreto-Lei n.º 625/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13. -/
def a117601 : Act := { key := "DL 625/1975", title := "Decreto-Lei n.º 625/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-13", refs := [] }
] }

/-- DL 626/1975: Decreto-Lei n.º 626/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13. -/
def a117602 : Act := { key := "DL 626/1975", title := "Decreto-Lei n.º 626/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-13", refs := [] }
] }

/-- DL 627/1975: Decreto-Lei n.º 627/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13. -/
def a117607 : Act := { key := "DL 627/1975", title := "Decreto-Lei n.º 627/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-13", refs := [{ act := "Decreto 45688/1964", art := "15", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-13", refs := [] }
] }

/-- DL 628/1975: Decreto-Lei n.º 628/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13. -/
def a117608 : Act := { key := "DL 628/1975", title := "Decreto-Lei n.º 628/75 - Diário do Governo n.º 263/1975, Série I de 1975-11-13.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1975-11-13", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1975-11-13", refs := [] }
] }

/-- DL 632/1975: Decreto-Lei n.º 632/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117612 : Act := { key := "DL 632/1975", title := "Decreto-Lei n.º 632/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 632/1975", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 632/1975", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 632/1975", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 632/1975", art := "1", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 632/1975", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 632/1975", art := "1", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 632/1975", art := "1", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1975-11-14", refs := [] }
] }

/-- Decreto 629/1975: Decreto n.º 629/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117613 : Act := { key := "Decreto 629/1975", title := "Decreto n.º 629/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] }
] }

/-- DL 631/1975: Decreto-Lei n.º 631/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117614 : Act := { key := "DL 631/1975", title := "Decreto-Lei n.º 631/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-14", refs := [{ act := "DL 631/1975", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- DL 630/1975: Decreto-Lei n.º 630/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117617 : Act := { key := "DL 630/1975", title := "Decreto-Lei n.º 630/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-14", refs := [] }
] }

/-- DL 633/1975: Decreto-Lei n.º 633/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117618 : Act := { key := "DL 633/1975", title := "Decreto-Lei n.º 633/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "130", status := .revoked, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "226", status := .revoked, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-14", refs := [] }
] }

/-- Decreto 634/1975: Decreto n.º 634/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117619 : Act := { key := "Decreto 634/1975", title := "Decreto n.º 634/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] }
] }

/-- Decreto 635/1975: Decreto n.º 635/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117620 : Act := { key := "Decreto 635/1975", title := "Decreto n.º 635/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] }
] }

/-- Decreto 636/1975: Decreto n.º 636/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117621 : Act := { key := "Decreto 636/1975", title := "Decreto n.º 636/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] }
] }

/-- Decreto 637/1975: Decreto n.º 637/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117622 : Act := { key := "Decreto 637/1975", title := "Decreto n.º 637/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] }
] }

/-- DL 638/1975: Decreto-Lei n.º 638/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117623 : Act := { key := "DL 638/1975", title := "Decreto-Lei n.º 638/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-14", refs := [] }
] }

/-- DL 639/1975: Decreto-Lei n.º 639/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14. -/
def a117624 : Act := { key := "DL 639/1975", title := "Decreto-Lei n.º 639/75 - Diário do Governo n.º 264/1975, Série I de 1975-11-14.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-14", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-14", refs := [] }
] }

/-- DL 644/1975: Decreto-Lei n.º 644/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15. -/
def a117625 : Act := { key := "DL 644/1975", title := "Decreto-Lei n.º 644/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "1", sub := "", ctx := "decreto" }, { act := "DL 644/1975", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "23", sub := "", ctx := "decreto" }, { act := "DL 644/1975", art := "25", sub := "", ctx := "decreto" }, { act := "DL 644/1975", art := "33", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "52", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "13", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "63", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "46", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "73", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 644/1975", art := "25", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1975-11-15", refs := [] }
] }

/-- DL 645/1975: Decreto-Lei n.º 645/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15. -/
def a117626 : Act := { key := "DL 645/1975", title := "Decreto-Lei n.º 645/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 539/1974", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1975-11-15", refs := [] }
] }

/-- DL 641/1975: Decreto-Lei n.º 641/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15. -/
def a117628 : Act := { key := "DL 641/1975", title := "Decreto-Lei n.º 641/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1975-11-15", refs := [] }
] }

/-- DL 640/1975: Decreto-Lei n.º 640/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15. -/
def a117630 : Act := { key := "DL 640/1975", title := "Decreto-Lei n.º 640/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-15", refs := [{ act := "DL 640/1975", art := "1", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 642/1975: Decreto n.º 642/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15. -/
def a117632 : Act := { key := "Decreto 642/1975", title := "Decreto n.º 642/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-15", refs := [{ act := "Decreto 642/1975", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1975-11-15", refs := [] }
] }

/-- Decreto 643/1975: Decreto n.º 643/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15. -/
def a117633 : Act := { key := "Decreto 643/1975", title := "Decreto n.º 643/75 - Diário do Governo n.º 265/1975, Série I de 1975-11-15.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "318", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "319", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "323", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "355-B", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "553", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "554", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "589", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "349-A", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "377", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "93", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "98", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "100", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "147", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "149", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "152", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "153", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "154", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "155", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "164", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "172", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "174", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "350", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-15", refs := [{ act := "Decreto 643/1975", art := "96", sub := "", ctx := "decreto" }, { act := "Decreto 643/1975", art := "170", sub := "", ctx := "decreto" }, { act := "Decreto 643/1975", art := "171", sub := "", ctx := "decreto" }, { act := "Decreto 643/1975", art := "190", sub := "", ctx := "decreto" }, { act := "Decreto 643/1975", art := "194", sub := "", ctx := "decreto" }, { act := "Decreto 643/1975", art := "196", sub := "", ctx := "decreto" }, { act := "Decreto 643/1975", art := "199", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-15", refs := [{ act := "Decreto 643/1975", art := "350", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1975-11-15", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1975-11-15", refs := [] }
] }

/-- DL 646/1975: Decreto-Lei n.º 646/75 - Diário do Governo n.º 266/1975, Série I de 1975-11-17. -/
def a117638 : Act := { key := "DL 646/1975", title := "Decreto-Lei n.º 646/75 - Diário do Governo n.º 266/1975, Série I de 1975-11-17.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-17", refs := [] }
] }

/-- DL 647/1975: Decreto-Lei n.º 647/75 - Diário do Governo n.º 266/1975, Série I de 1975-11-17. -/
def a117639 : Act := { key := "DL 647/1975", title := "Decreto-Lei n.º 647/75 - Diário do Governo n.º 266/1975, Série I de 1975-11-17.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-17", refs := [] }
] }

/-- Portaria 674/1975: Portaria n.º 674/75 - Diário do Governo n.º 266/1975, Série I de 1975-11-17. -/
def a117640 : Act := { key := "Portaria 674/1975", title := "Portaria n.º 674/75 - Diário do Governo n.º 266/1975, Série I de 1975-11-17.", articles := [
    { ctx := "decreto", label := "101", status := .inForce, vigor := "1975-11-17", refs := [] },
    { ctx := "decreto", label := "102", status := .inForce, vigor := "1975-11-17", refs := [] }
] }

/-- DL 650/1975: Decreto-Lei n.º 650/75 - Diário do Governo n.º 267/1975, Série I de 1975-11-18. -/
def a117643 : Act := { key := "DL 650/1975", title := "Decreto-Lei n.º 650/75 - Diário do Governo n.º 267/1975, Série I de 1975-11-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "65", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "66", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "67", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "68", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "69", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "70", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "71", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "77", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "84", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "87", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "110", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-18", refs := [] }
] }

/-- DL 649/1975: Decreto-Lei n.º 649/75 - Diário do Governo n.º 267/1975, Série I de 1975-11-18. -/
def a117644 : Act := { key := "DL 649/1975", title := "Decreto-Lei n.º 649/75 - Diário do Governo n.º 267/1975, Série I de 1975-11-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1975-11-18", refs := [] }
] }

/-- DL 648/1975: Decreto-Lei n.º 648/75 - Diário do Governo n.º 267/1975, Série I de 1975-11-18. -/
def a117648 : Act := { key := "DL 648/1975", title := "Decreto-Lei n.º 648/75 - Diário do Governo n.º 267/1975, Série I de 1975-11-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-18", refs := [] }
] }

/-- DL 651/1975: Decreto-Lei n.º 651/75 - Diário do Governo n.º 268/1975, Série I de 1975-11-19. -/
def a117653 : Act := { key := "DL 651/1975", title := "Decreto-Lei n.º 651/75 - Diário do Governo n.º 268/1975, Série I de 1975-11-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-19", refs := [{ act := "DL 651/1975", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-19", refs := [] }
] }

/-- DL 651-A/1975: Decreto-Lei n.º 651-A/75 - Diário do Governo n.º 268/1975, 1º Suplemento, Série I de 1975-11-19. -/
def a117658 : Act := { key := "DL 651-A/1975", title := "Decreto-Lei n.º 651-A/75 - Diário do Governo n.º 268/1975, 1º Suplemento, Série I de 1975-11-19.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-19", refs := [] }
] }

/-- Lei 14/1975: Lei n.º 14/75 - Diário do Governo n.º 269/1975, 1º Suplemento, Série I de 1975-11-20. -/
def a117660 : Act := { key := "Lei 14/1975", title := "Lei n.º 14/75 - Diário do Governo n.º 269/1975, 1º Suplemento, Série I de 1975-11-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-20", refs := [] }
] }

/-- DL 652/1975: Decreto-Lei n.º 652/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20. -/
def a117661 : Act := { key := "DL 652/1975", title := "Decreto-Lei n.º 652/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1975-11-20", refs := [] }
] }

/-- DL 653/1975: Decreto-Lei n.º 653/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20. -/
def a117662 : Act := { key := "DL 653/1975", title := "Decreto-Lei n.º 653/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1975-11-20", refs := [{ act := "DL 147-D/1975", art := "3", sub := "", ctx := "" }, { act := "DL 147-D/1975", art := "4", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1975-11-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1975-11-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1975-11-20", refs := [{ act := "DL 653/1975", art := "2", sub := "b", ctx := "decreto" }, { act := "DL 653/1975", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1975-11-20", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1975-11-20", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1975-11-20", refs := [] }
] }

/-- DL 654/1975: Decreto-Lei n.º 654/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20. -/
def a117663 : Act := { key := "DL 654/1975", title := "Decreto-Lei n.º 654/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-20", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-20", refs := [] }
] }

/-- Decreto 655/1975: Decreto n.º 655/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20. -/
def a117665 : Act := { key := "Decreto 655/1975", title := "Decreto n.º 655/75 - Diário do Governo n.º 269/1975, Série I de 1975-11-20.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1975-11-20", refs := [] }
] }

/-- DL 655-A/1975: Decreto-Lei n.º 655-A/75 - Diário do Governo n.º 269/1975, 2º Suplemento, Série I de 1975-11-20. -/
def a117666 : Act := { key := "DL 655-A/1975", title := "Decreto-Lei n.º 655-A/75 - Diário do Governo n.º 269/1975, 2º Suplemento, Série I de 1975-11-20.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1975-11-20", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1975-11-20", refs := [] }
] }

end PtLaw.Acts