import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- RCM 65/2024: Resolução do Conselho de Ministros n.º 65/2024 - Diário da República n.º 81/2024, Série I de 2024-04-24 -/
def a270888 : Act := { key := "RCM 65/2024", title := "Resolução do Conselho de Ministros n.º 65/2024 - Diário da República n.º 81/2024, Série I de 2024-04-24", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2024-04-24", refs := [{ act := "RCM 65/2024", art := "13", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2024-04-24", refs := [{ act := "RCM 65/2024", art := "14", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2024-04-24", refs := [{ act := "RCM 65/2024", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2024-04-24", refs := [{ act := "Lei 98/2021", art := "27", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2024-04-24", refs := [{ act := "RCM 65/2024", art := "26", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2024-04-24", refs := [] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2024-04-24", refs := [] }
] }

/-- DLR 1/2024/A: Decreto Legislativo Regional n.º 1/2024/A - Diário da República n.º 86/2024, Série I de 2024-05-03 -/
def a270896 : Act := { key := "DLR 1/2024/A", title := "Decreto Legislativo Regional n.º 1/2024/A - Diário da República n.º 86/2024, Série I de 2024-05-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-05-03", refs := [] }
] }

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 5/2024/A: Resolução da Assembleia Legislativa da Região Autónoma dos Açores n.º 5/2024/A - Diário da República n.º 88/2024, Série I de 2024-05-07 -/
def a270898 : Act := { key := "Resolução da Assembleia Legislativa da Região Autónoma dos Açores 5/2024/A", title := "Resolução da Assembleia Legislativa da Região Autónoma dos Açores n.º 5/2024/A - Diário da República n.º 88/2024, Série I de 2024-05-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-05-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-05-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-05-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-05-07", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-05-07", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-05-07", refs := [] }
] }

/-- DL 31/2024: Decreto-Lei n.º 31/2024 - Diário da República n.º 89/2024, Série I de 2024-05-08 -/
def a270900 : Act := { key := "DL 31/2024", title := "Decreto-Lei n.º 31/2024 - Diário da República n.º 89/2024, Série I de 2024-05-08", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-05-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-05-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-05-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-05-08", refs := [] }
] }

/-- DL 33/2024: Decreto-Lei n.º 33/2024 - Diário da República n.º 94/2024, Série I de 2024-05-15 -/
def a270910 : Act := { key := "DL 33/2024", title := "Decreto-Lei n.º 33/2024 - Diário da República n.º 94/2024, Série I de 2024-05-15", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-05-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-05-15", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-05-15", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-05-15", refs := [] }
] }

/-- DL 34/2024: Decreto-Lei n.º 34/2024 - Diário da República n.º 96/2024, Série I de 2024-05-17 -/
def a270911 : Act := { key := "DL 34/2024", title := "Decreto-Lei n.º 34/2024 - Diário da República n.º 96/2024, Série I de 2024-05-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-05-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-05-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-05-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-05-17", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-05-17", refs := [] }
] }

/-- DL 35/2024: Decreto-Lei n.º 35/2024 - Diário da República n.º 98/2024, Série I de 2024-05-21 -/
def a270913 : Act := { key := "DL 35/2024", title := "Decreto-Lei n.º 35/2024 - Diário da República n.º 98/2024, Série I de 2024-05-21", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 35/2024", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 35/2024", art := "14", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 35/2024", art := "4", sub := "n2/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 35/2024", art := "23", sub := "", ctx := "anexo" }] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "3", sub := "", ctx := "" }, { act := "DL 232/2005", art := "3", sub := "n1", ctx := "" }, { act := "DL 232/2005", art := "3", sub := "n2", ctx := "" }] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "4", sub := "n1/c", ctx := "" }, { act := "DL 232/2005", art := "4", sub := "n2/b", ctx := "" }] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "9", sub := "n1", ctx := "" }, { act := "DL 232/2005", art := "9", sub := "n2", ctx := "" }] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 35/2024", art := "10", sub := "c", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "4", sub := "n1/d", ctx := "" }, { act := "DL 35/2024", art := "8", sub := "n1", ctx := "anexo2" }, { act := "DL 35/2024", art := "8", sub := "n2", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 35/2024", art := "8", sub := "n1", ctx := "anexo2" }, { act := "DL 35/2024", art := "9", sub := "n2", ctx := "anexo2" }, { act := "DL 35/2024", art := "9", sub := "n3/a", ctx := "anexo2" }, { act := "DL 35/2024", art := "8", sub := "n2", ctx := "anexo2" }, { act := "DL 35/2024", art := "9", sub := "n3/b", ctx := "anexo2" }, { act := "DL 35/2024", art := "9", sub := "n4", ctx := "anexo2" }] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "7", sub := "n1", ctx := "" }, { act := "DL 35/2024", art := "15", sub := "", ctx := "" }, { act := "DL 35/2024", art := "26", sub := "", ctx := "" }, { act := "DL 232/2005", art := "7", sub := "n1/g", ctx := "" }, { act := "DL 232/2005", art := "7", sub := "n1/h", ctx := "" }, { act := "DL 232/2005", art := "7", sub := "n1/i", ctx := "" }] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2024-05-21", refs := [{ act := "Lei 82-E/2014", art := "115", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 4/2015", art := "91", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "6", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2024-05-21", refs := [] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2024-05-21", refs := [{ act := "DL 232/2005", art := "20", sub := "n2", ctx := "" }, { act := "DL 232/2005", art := "20", sub := "n2/a", ctx := "" }] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2024-05-21", refs := [] }
] }

/-- DL 36/2024: Decreto-Lei n.º 36/2024 - Diário da República n.º 98/2024, Série I de 2024-05-21 -/
def a270914 : Act := { key := "DL 36/2024", title := "Decreto-Lei n.º 36/2024 - Diário da República n.º 98/2024, Série I de 2024-05-21", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2024-05-21", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2024-05-21", refs := [] }
] }

/-- DL 37/2024: Decreto-Lei n.º 37/2024 - Diário da República n.º 103/2024, Série I de 2024-05-28 -/
def a270928 : Act := { key := "DL 37/2024", title := "Decreto-Lei n.º 37/2024 - Diário da República n.º 103/2024, Série I de 2024-05-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-05-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-05-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-05-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-05-28", refs := [] }
] }

/-- DL 38/2024: Decreto-Lei n.º 38/2024 - Diário da República n.º 108/2024, Série I de 2024-06-05 -/
def a270943 : Act := { key := "DL 38/2024", title := "Decreto-Lei n.º 38/2024 - Diário da República n.º 108/2024, Série I de 2024-06-05", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-05", refs := [{ act := "DL 18/2008", art := "24", sub := "n1/c", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-06-05", refs := [{ act := "DL 38/2024", art := "1", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-06-05", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-06-05", refs := [] }
] }

/-- Lei 30/2024: Lei n.º 30/2024 - Diário da República n.º 109/2024, Série I de 2024-06-06 -/
def a270946 : Act := { key := "Lei 30/2024", title := "Lei n.º 30/2024 - Diário da República n.º 109/2024, Série I de 2024-06-06", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-06", refs := [] }
] }

/-- DL 39/2024: Decreto-Lei n.º 39/2024 - Diário da República n.º 109/2024, Série I de 2024-06-06 -/
def a270948 : Act := { key := "DL 39/2024", title := "Decreto-Lei n.º 39/2024 - Diário da República n.º 109/2024, Série I de 2024-06-06", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-06", refs := [] }
] }

/-- DL 40/2024: Decreto-Lei n.º 40/2024 - Diário da República n.º 110/2024, Série I de 2024-06-07 -/
def a270955 : Act := { key := "DL 40/2024", title := "Decreto-Lei n.º 40/2024 - Diário da República n.º 110/2024, Série I de 2024-06-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-07", refs := [] }
] }

/-- DRR 4/2024/A: Decreto Regulamentar Regional n.º 4/2024/A - Diário da República n.º 116/2024, Série I de 2024-06-18 -/
def a270979 : Act := { key := "DRR 4/2024/A", title := "Decreto Regulamentar Regional n.º 4/2024/A - Diário da República n.º 116/2024, Série I de 2024-06-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "2024-06-18", refs := [] }
] }

/-- DRR 5/2024/A: Decreto Regulamentar Regional n.º 5/2024/A - Diário da República n.º 116/2024, Série I de 2024-06-18 -/
def a270980 : Act := { key := "DRR 5/2024/A", title := "Decreto Regulamentar Regional n.º 5/2024/A - Diário da República n.º 116/2024, Série I de 2024-06-18", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-06-18", refs := [{ act := "DRR 5/2024/A", art := "13", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-06-18", refs := [{ act := "DL 5/2023", art := "15", sub := "", ctx := "" }, { act := "DRR 5/2024/A", art := "2", sub := "n3/d", ctx := "anexo" }, { act := "DRR 5/2024/A", art := "2", sub := "n3/c", ctx := "anexo" }, { act := "DRR 5/2024/A", art := "2", sub := "n3/g", ctx := "anexo" }, { act := "DRR 5/2024/A", art := "2", sub := "n3/b", ctx := "anexo" }, { act := "DRR 5/2024/A", art := "2", sub := "n3/f", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-06-18", refs := [{ act := "DL 5/2023", art := "19", sub := "", ctx := "" }, { act := "DRR 5/2024/A", art := "13", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-06-18", refs := [{ act := "DRR 5/2024/A", art := "2", sub := "n3/e", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-06-18", refs := [{ act := "DRR 5/2024/A", art := "2", sub := "n3/b", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-06-18", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2024-06-18", refs := [{ act := "DRR 5/2024/A", art := "2", sub := "n2/c", ctx := "anexo" }, { act := "DRR 5/2024/A", art := "7", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2024-06-18", refs := [{ act := "DL 5/2023", art := "2", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2024-06-18", refs := [] }
] }

/-- Lei 30-A/2024: Lei n.º 30-A/2024 - Diário da República n.º 118/2024, Suplemento, Série I de 2024-06-20 -/
def a270983 : Act := { key := "Lei 30-A/2024", title := "Lei n.º 30-A/2024 - Diário da República n.º 118/2024, Suplemento, Série I de 2024-06-20", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-20", refs := [{ act := "Lei 82-E/2014", art := "13", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-20", refs := [] }
] }

/-- DLR 2/2024/A: Decreto Legislativo Regional n.º 2/2024/A - Diário da República n.º 120/2024, Série I de 2024-06-24 -/
def a270988 : Act := { key := "DLR 2/2024/A", title := "Decreto Legislativo Regional n.º 2/2024/A - Diário da República n.º 120/2024, Série I de 2024-06-24", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 2/2024/A", art := "36", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 22/2023/A", art := "4", sub := "", ctx := "" }, { act := "DLR 22/2023/A", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 13/2019/A", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2024-06-24", refs := [{ act := "Lei 11/1990", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 23/1987/A", art := "8", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "2024-06-24", refs := [{ act := "Lei 8/2012", art := "6", sub := "n1/b", ctx := "" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 27/2015/A", art := "43", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 2/1999/A", art := "6", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 2/1999/A", art := "9", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 1/2023/A", art := "38", sub := "", ctx := "" }, { act := "DL 215/1989", art := "41-B", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 15-A/2021/A", art := "54", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DL 109-E/2021", art := "1", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 2/2024/A", art := "53", sub := "", ctx := "decreto" }, { act := "DLR 2/2024/A", art := "54", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 8/2002/A", art := "11", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 25/2008/A", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DLR 8/2002/A", art := "6", sub := "n2/a", ctx := "" }, { act := "DLR 8/2002/A", art := "6", sub := "n2/b", ctx := "" }, { act := "DLR 8/2002/A", art := "6", sub := "n2/c", ctx := "" }, { act := "DLR 8/2002/A", art := "6", sub := "n2/e", ctx := "" }, { act := "DLR 8/2002/A", art := "6", sub := "n2/f", ctx := "" }, { act := "DLR 8/2002/A", art := "6", sub := "n2/g", ctx := "" }, { act := "DLR 8/2002/A", art := "6", sub := "n2/h", ctx := "" }] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "anexo", label := "76", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "anexo2", label := "77", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "anexo2", label := "78", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "anexo2", label := "79", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "anexo2", label := "80", status := .inForce, vigor := "2024-06-24", refs := [{ act := "DL 166/2019", art := "19", sub := "", ctx := "" }] },
    { ctx := "anexo2", label := "81", status := .inForce, vigor := "2024-06-24", refs := [] },
    { ctx := "anexo2", label := "82", status := .inForce, vigor := "2024-06-24", refs := [] }
] }

/-- DLR 3/2024/A: Decreto Legislativo Regional n.º 3/2024/A - Diário da República n.º 123/2024, Série I de 2024-06-27 -/
def a270993 : Act := { key := "DLR 3/2024/A", title := "Decreto Legislativo Regional n.º 3/2024/A - Diário da República n.º 123/2024, Série I de 2024-06-27", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-27", refs := [] }
] }

/-- Lei 31/2024: Lei n.º 31/2024 - Diário da República n.º 124/2024, Série I de 2024-06-28 -/
def a270994 : Act := { key := "Lei 31/2024", title := "Lei n.º 31/2024 - Diário da República n.º 124/2024, Série I de 2024-06-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-06-28", refs := [] }
] }

/-- DL 41-A/2024: Decreto-Lei n.º 41-A/2024 - Diário da República n.º 124/2024, Suplemento, Série I de 2024-06-28 -/
def a271006 : Act := { key := "DL 41-A/2024", title := "Decreto-Lei n.º 41-A/2024 - Diário da República n.º 124/2024, Suplemento, Série I de 2024-06-28", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-06-28", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-06-28", refs := [] }
] }

/-- DRR 6/2024/A: Decreto Regulamentar Regional n.º 6/2024/A - Diário da República n.º 125/2024, Série I de 2024-07-01 -/
def a271008 : Act := { key := "DRR 6/2024/A", title := "Decreto Regulamentar Regional n.º 6/2024/A - Diário da República n.º 125/2024, Série I de 2024-07-01", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 6/2024/A", art := "5", sub := "n1/a", ctx := "decreto" }, { act := "DRR 6/2024/A", art := "5", sub := "n1/b", ctx := "decreto" }, { act := "DRR 6/2024/A", art := "5", sub := "n1/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 6/2024/A", art := "25", sub := "", ctx := "decreto" }, { act := "DRR 6/2024/A", art := "7", sub := "", ctx := "decreto" }, { act := "DRR 6/2024/A", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DL 47344/1966", art := "559", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2024-07-01", refs := [] }
] }

/-- DRR 7/2024/A: Decreto Regulamentar Regional n.º 7/2024/A - Diário da República n.º 125/2024, Série I de 2024-07-01 -/
def a271009 : Act := { key := "DRR 7/2024/A", title := "Decreto Regulamentar Regional n.º 7/2024/A - Diário da República n.º 125/2024, Série I de 2024-07-01", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 4/2021/A", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 7/2024/A", art := "1", sub := "", ctx := "anexo" }, { act := "DRR 7/2024/A", art := "12", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 7/2024/A", art := "12", sub := "n3", ctx := "anexo" }, { act := "DRR 7/2024/A", art := "3", sub := "n3/c", ctx := "anexo" }, { act := "DRR 7/2024/A", art := "17", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 7/2024/A", art := "14", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "14-A", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 7/2024/A", art := "3", sub := "n1", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2024-07-01", refs := [{ act := "DRR 7/2024/A", art := "7", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2024-07-01", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2024-07-01", refs := [] }
] }

/-- DL 42/2024: Decreto-Lei n.º 42/2024 - Diário da República n.º 126/2024, Série I de 2024-07-02 -/
def a271010 : Act := { key := "DL 42/2024", title := "Decreto-Lei n.º 42/2024 - Diário da República n.º 126/2024, Série I de 2024-07-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-02", refs := [] }
] }

/-- DL 43/2024: Decreto-Lei n.º 43/2024 - Diário da República n.º 126/2024, Série I de 2024-07-02 -/
def a271011 : Act := { key := "DL 43/2024", title := "Decreto-Lei n.º 43/2024 - Diário da República n.º 126/2024, Série I de 2024-07-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-02", refs := [{ act := "DL 555/1999", art := "108-C", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-02", refs := [] }
] }

/-- DL 43-A/2024: Decreto-Lei n.º 43-A/2024 - Diário da República n.º 126/2024, Suplemento, Série I de 2024-07-02 -/
def a271013 : Act := { key := "DL 43-A/2024", title := "Decreto-Lei n.º 43-A/2024 - Diário da República n.º 126/2024, Suplemento, Série I de 2024-07-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "12-A", status := .inForce, vigor := "2024-07-02", refs := [{ act := "DL 43-A/2024", art := "8", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "23-A", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "32-A", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "2024-07-02", refs := [] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "2024-07-02", refs := [] }
] }

/-- Decreto do Presidente da República 59/2024: Decreto do Presidente da República n.º 59/2024 - Diário da República n.º 127/2024, Série I de 2024-07-03 -/
def a271016 : Act := { key := "Decreto do Presidente da República 59/2024", title := "Decreto do Presidente da República n.º 59/2024 - Diário da República n.º 127/2024, Série I de 2024-07-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-03", refs := [] }
] }

/-- Decreto do Presidente da República 60/2024: Decreto do Presidente da República n.º 60/2024 - Diário da República n.º 127/2024, Série I de 2024-07-03 -/
def a271017 : Act := { key := "Decreto do Presidente da República 60/2024", title := "Decreto do Presidente da República n.º 60/2024 - Diário da República n.º 127/2024, Série I de 2024-07-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-03", refs := [] }
] }

/-- DRR 8/2024/A: Decreto Regulamentar Regional n.º 8/2024/A - Diário da República n.º 127/2024, Série I de 2024-07-03 -/
def a271020 : Act := { key := "DRR 8/2024/A", title := "Decreto Regulamentar Regional n.º 8/2024/A - Diário da República n.º 127/2024, Série I de 2024-07-03", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "2024-07-03", refs := [{ act := "DRR 1/1984/A", art := "4", sub := "n9", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "2024-07-03", refs := [{ act := "DLR 2/2024/A", art := "50", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "2024-07-03", refs := [{ act := "DLR 2/2024/A", art := "57", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "2024-07-03", refs := [{ act := "DLR 2/2024/A", art := "36", sub := "", ctx := "" }, { act := "DLR 2/2024/A", art := "36", sub := "n2/c", ctx := "" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "2024-07-03", refs := [{ act := "DLR 2/2024/A", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "2024-07-03", refs := [{ act := "DLR 2/2024/A", art := "18", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "2024-07-03", refs := [{ act := "Lei 110/2009", art := "198", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "2024-07-03", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "2024-07-03", refs := [] }
] }

/-- DRR 9/2024/A: Decreto Regulamentar Regional n.º 9/2024/A - Diário da República n.º 128/2024, Série I de 2024-07-04 -/
def a271024 : Act := { key := "DRR 9/2024/A", title := "Decreto Regulamentar Regional n.º 9/2024/A - Diário da República n.º 128/2024, Série I de 2024-07-04", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-04", refs := [{ act := "DRR 9/2024/A", art := "1", sub := "n3", ctx := "decreto" }, { act := "DRR 9/2024/A", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-07-04", refs := [{ act := "DRR 9/2024/A", art := "4", sub := "", ctx := "" }, { act := "DRR 9/2024/A", art := "5-A", sub := "", ctx := "" }, { act := "DRR 9/2024/A", art := "2", sub := "", ctx := "anexo" }, { act := "DRR 9/2024/A", art := "5", sub := "n2", ctx := "anexo" }, { act := "DRR 9/2024/A", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-07-04", refs := [{ act := "DRR 9/2024/A", art := "1", sub := "n3", ctx := "anexo" }, { act := "DRR 9/2024/A", art := "2", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "5-A", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-07-04", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-07-04", refs := [] }
] }

/-- DRR 10/2024/A: Decreto Regulamentar Regional n.º 10/2024/A - Diário da República n.º 129/2024, Série I de 2024-07-05 -/
def a271026 : Act := { key := "DRR 10/2024/A", title := "Decreto Regulamentar Regional n.º 10/2024/A - Diário da República n.º 129/2024, Série I de 2024-07-05", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "1", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "2", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "3", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "4", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "5", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "6", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "7", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "8", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "9", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "10", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "11", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "12", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "13", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "14", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "15", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "16", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "17", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "18", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "19", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "20", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "21", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "22", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "23", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "24", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "25", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "26", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "27", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "28", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "29", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "30", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "31", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "32", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "33", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "34", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "35", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "36", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "37", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "38", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "39", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "40", status := .inForce, vigor := "2024-07-05", refs := [] },
    { ctx := "anexo2", label := "41", status := .inForce, vigor := "2024-07-05", refs := [] }
] }

/-- DLR 4/2024/A: Decreto Legislativo Regional n.º 4/2024/A - Diário da República n.º 132/2024, Série I de 2024-07-10 -/
def a271036 : Act := { key := "DLR 4/2024/A", title := "Decreto Legislativo Regional n.º 4/2024/A - Diário da República n.º 132/2024, Série I de 2024-07-10", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-10", refs := [] }
] }

/-- DL 45/2024: Decreto-Lei n.º 45/2024 - Diário da República n.º 134/2024, Série I de 2024-07-12 -/
def a271040 : Act := { key := "DL 45/2024", title := "Decreto-Lei n.º 45/2024 - Diário da República n.º 134/2024, Série I de 2024-07-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-12", refs := [] }
] }

/-- DRR 13/2024/M: Decreto Regulamentar Regional n.º 13/2024/M - Diário da República n.º 134/2024, Série I de 2024-07-12 -/
def a271042 : Act := { key := "DRR 13/2024/M", title := "Decreto Regulamentar Regional n.º 13/2024/M - Diário da República n.º 134/2024, Série I de 2024-07-12", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2024-07-12", refs := [] }
] }

/-- DL 45-A/2024: Decreto-Lei n.º 45-A/2024 - Diário da República n.º 134/2024, Suplemento, Série I de 2024-07-12 -/
def a271043 : Act := { key := "DL 45-A/2024", title := "Decreto-Lei n.º 45-A/2024 - Diário da República n.º 134/2024, Suplemento, Série I de 2024-07-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-12", refs := [{ act := "DL 103/2023", art := "13", sub := "n1/c", ctx := "" }, { act := "DL 62/1979", art := "5", sub := "", ctx := "" }, { act := "DL 62/1979", art := "6", sub := "", ctx := "" }, { act := "DL 103/2023", art := "4", sub := "n3", ctx := "" }, { act := "DL 62/1979", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-12", refs := [{ act := "DL 45-A/2024", art := "2", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-12", refs := [] }
] }

/-- DL 45-B/2024: Decreto-Lei n.º 45-B/2024 - Diário da República n.º 134/2024, Suplemento, Série I de 2024-07-12 -/
def a271044 : Act := { key := "DL 45-B/2024", title := "Decreto-Lei n.º 45-B/2024 - Diário da República n.º 134/2024, Suplemento, Série I de 2024-07-12", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-12", refs := [{ act := "DL 139-A/1990", art := "22", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-12", refs := [{ act := "DL 139-B/2023", art := "6", sub := "", ctx := "" }, { act := "DL 139-B/2023", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2024-07-12", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "2024-07-12", refs := [] }
] }

/-- DRR 11/2024/A: Decreto Regulamentar Regional n.º 11/2024/A - Diário da República n.º 135/2024, Série I de 2024-07-15 -/
def a271046 : Act := { key := "DRR 11/2024/A", title := "Decreto Regulamentar Regional n.º 11/2024/A - Diário da República n.º 135/2024, Série I de 2024-07-15", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-15", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-15", refs := [{ act := "DLR 5/2010/A", art := "2", sub := "n1", ctx := "" }, { act := "DRR 11/2024/A", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-15", refs := [{ act := "DLR 5/2010/A", art := "8-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-15", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-15", refs := [{ act := "DLR 5/2010/A", art := "8-A", sub := "", ctx := "" }, { act := "DRR 11/2024/A", art := "3", sub := "e", ctx := "decreto" }, { act := "DLR 5/2010/A", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-07-15", refs := [{ act := "DLR 5/2010/A", art := "3", sub := "n6", ctx := "" }, { act := "DLR 5/2010/A", art := "8-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-07-15", refs := [{ act := "DRR 11/2024/A", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-07-15", refs := [{ act := "DLR 5/2010/A", art := "8-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-07-15", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-07-15", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2024-07-15", refs := [] }
] }

/-- DL 46/2024: Decreto-Lei n.º 46/2024 - Diário da República n.º 137/2024, Série I de 2024-07-17 -/
def a271050 : Act := { key := "DL 46/2024", title := "Decreto-Lei n.º 46/2024 - Diário da República n.º 137/2024, Série I de 2024-07-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-17", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-17", refs := [] }
] }

/-- DL 47/2024: Decreto-Lei n.º 47/2024 - Diário da República n.º 137/2024, Série I de 2024-07-17 -/
def a271051 : Act := { key := "DL 47/2024", title := "Decreto-Lei n.º 47/2024 - Diário da República n.º 137/2024, Série I de 2024-07-17", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-17", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-17", refs := [{ act := "DL 43-A/2022", art := "2", sub := "", ctx := "" }, { act := "DL 73/2010", art := "92-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-17", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-17", refs := [] }
] }

/-- DL 48/2024: Decreto-Lei n.º 48/2024 - Diário da República n.º 143/2024, Série I de 2024-07-25 -/
def a271066 : Act := { key := "DL 48/2024", title := "Decreto-Lei n.º 48/2024 - Diário da República n.º 143/2024, Série I de 2024-07-25", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-25", refs := [] }
] }

/-- DL 48-C/2024: Decreto-Lei n.º 48-C/2024 - Diário da República n.º 147/2024, Suplemento, Série I de 2024-07-31 -/
def a271092 : Act := { key := "DL 48-C/2024", title := "Decreto-Lei n.º 48-C/2024 - Diário da República n.º 147/2024, Suplemento, Série I de 2024-07-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-07-31", refs := [{ act := "DL 485/1999", art := "7", sub := "b", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-07-31", refs := [{ act := "DL 498/1972", art := "6", sub := "n1", ctx := "" }, { act := "DL 498/1972", art := "48", sub := "", ctx := "" }, { act := "Lei 110/2009", art := "44", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-07-31", refs := [{ act := "DL 48-C/2024", art := "7", sub := "", ctx := "anexo" }, { act := "DL 48-C/2024", art := "8", sub := "", ctx := "anexo" }, { act := "DL 48-C/2024", art := "5", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-07-31", refs := [{ act := "DL 48-C/2024", art := "1", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-07-31", refs := [{ act := "DL 48-C/2024", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-07-31", refs := [] }
] }

/-- DL 48-D/2024: Decreto-Lei n.º 48-D/2024 - Diário da República n.º 147/2024, Suplemento, Série I de 2024-07-31 -/
def a271093 : Act := { key := "DL 48-D/2024", title := "Decreto-Lei n.º 48-D/2024 - Diário da República n.º 147/2024, Suplemento, Série I de 2024-07-31", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-07-31", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-07-31", refs := [] }
] }

/-- DLR 5/2024/A: Decreto Legislativo Regional n.º 5/2024/A - Diário da República n.º 149/2024, Série I de 2024-08-02 -/
def a271097 : Act := { key := "DLR 5/2024/A", title := "Decreto Legislativo Regional n.º 5/2024/A - Diário da República n.º 149/2024, Série I de 2024-08-02", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-08-02", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "2024-08-02", refs := [{ act := "DLR 5/2024/A", art := "7", sub := "n1", ctx := "decreto" }, { act := "DLR 5/2024/A", art := "4", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "2024-08-02", refs := [] }
] }

/-- Lei 32/2024: Lei n.º 32/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07 -/
def a271103 : Act := { key := "Lei 32/2024", title := "Lei n.º 32/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-07", refs := [] }
] }

/-- Lei 33/2024: Lei n.º 33/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07 -/
def a271104 : Act := { key := "Lei 33/2024", title := "Lei n.º 33/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-07", refs := [] }
] }

/-- Lei 34/2024: Lei n.º 34/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07 -/
def a271105 : Act := { key := "Lei 34/2024", title := "Lei n.º 34/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-07", refs := [{ act := "Lei 82-E/2014", art := "78-E", sub := "n1/b", ctx := "" }, { act := "Lei 82-E/2014", art := "78-E", sub := "n1/c", ctx := "" }, { act := "Lei 82-E/2014", art := "78-E", sub := "n1/d", ctx := "" }, { act := "Lei 82-E/2014", art := "25", sub := "", ctx := "" }, { act := "Lei 82-E/2014", art := "53", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-07", refs := [] }
] }

/-- Lei 35/2024: Lei n.º 35/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07 -/
def a271106 : Act := { key := "Lei 35/2024", title := "Lei n.º 35/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-07", refs := [{ act := "DL 287/2003", art := "44", sub := "n3", ctx := "" }, { act := "Lei 82-E/2014", art := "10", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-07", refs := [] }
] }

/-- Lei 36/2024: Lei n.º 36/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07 -/
def a271107 : Act := { key := "Lei 36/2024", title := "Lei n.º 36/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-07", refs := [{ act := "Lei 82-E/2014", art := "78-E", sub := "n4/a", ctx := "" }, { act := "Lei 82-E/2014", art := "78-E", sub := "n4/b", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-07", refs := [] }
] }

/-- Lei 38/2024: Lei n.º 38/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07 -/
def a271108 : Act := { key := "Lei 38/2024", title := "Lei n.º 38/2024 - Diário da República n.º 152/2024, Série I de 2024-08-07", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-07", refs := [] }
] }

/-- DRR 14/2024/M: Decreto Regulamentar Regional n.º 14/2024/M - Diário da República n.º 152/2024, Série I de 2024-08-07 -/
def a271109 : Act := { key := "DRR 14/2024/M", title := "Decreto Regulamentar Regional n.º 14/2024/M - Diário da República n.º 152/2024, Série I de 2024-08-07", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "2024-08-07", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "2024-08-07", refs := [] }
] }

/-- DL 49/2024: Decreto-Lei n.º 49/2024 - Diário da República n.º 153/2024, Série I de 2024-08-08 -/
def a271110 : Act := { key := "DL 49/2024", title := "Decreto-Lei n.º 49/2024 - Diário da República n.º 153/2024, Série I de 2024-08-08", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-08", refs := [{ act := "DL 49/2024", art := "2", sub := "n2", ctx := "decreto" }, { act := "DL 49/2024", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-08", refs := [{ act := "Lei 37/2014", art := "4-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-08-08", refs := [{ act := "DL 49/2024", art := "1", sub := "", ctx := "decreto" }, { act := "DL 49/2024", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-08-08", refs := [{ act := "DL 49/2024", art := "3", sub := "n3", ctx := "decreto" }, { act := "DL 49/2024", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-08-08", refs := [] }
] }

/-- Decreto 2/2024: Decreto n.º 2/2024 - Diário da República n.º 153/2024, Série I de 2024-08-08 -/
def a271114 : Act := { key := "Decreto 2/2024", title := "Decreto n.º 2/2024 - Diário da República n.º 153/2024, Série I de 2024-08-08", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-08", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-08", refs := [] }
] }

/-- DL 50/2024: Decreto-Lei n.º 50/2024 - Diário da República n.º 156/2024, Série I de 2024-08-13 -/
def a271118 : Act := { key := "DL 50/2024", title := "Decreto-Lei n.º 50/2024 - Diário da República n.º 156/2024, Série I de 2024-08-13", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-13", refs := [] }
] }

/-- Decreto 3/2024: Decreto n.º 3/2024 - Diário da República n.º 159/2024, Série I de 2024-08-19 -/
def a271140 : Act := { key := "Decreto 3/2024", title := "Decreto n.º 3/2024 - Diário da República n.º 159/2024, Série I de 2024-08-19", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-19", refs := [] }
] }

/-- DRR 15/2024/M: Decreto Regulamentar Regional n.º 15/2024/M - Diário da República n.º 163/2024, Série I de 2024-08-23 -/
def a271159 : Act := { key := "DRR 15/2024/M", title := "Decreto Regulamentar Regional n.º 15/2024/M - Diário da República n.º 163/2024, Série I de 2024-08-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "2024-08-23", refs := [{ act := "DRR 13/2024/M", art := "1", sub := "b", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "2024-08-23", refs := [{ act := "DL 11/2012", art := "3", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "2024-08-23", refs := [{ act := "DLR 11/2018/M", art := "6", sub := "", ctx := "" }, { act := "DLR 11/2018/M", art := "9", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "2024-08-23", refs := [{ act := "Lei 75/2014", art := "5", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "2024-08-23", refs := [] }
] }

/-- DRR 16/2024/M: Decreto Regulamentar Regional n.º 16/2024/M - Diário da República n.º 163/2024, Série I de 2024-08-23 -/
def a271160 : Act := { key := "DRR 16/2024/M", title := "Decreto Regulamentar Regional n.º 16/2024/M - Diário da República n.º 163/2024, Série I de 2024-08-23", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "2024-08-23", refs := [] }
] }

/-- DL 50-A/2024: Decreto-Lei n.º 50-A/2024 - Diário da República n.º 163/2024, Suplemento, Série I de 2024-08-23 -/
def a271161 : Act := { key := "DL 50-A/2024", title := "Decreto-Lei n.º 50-A/2024 - Diário da República n.º 163/2024, Suplemento, Série I de 2024-08-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-23", refs := [] }
] }

/-- DL 50-B/2024: Decreto-Lei n.º 50-B/2024 - Diário da República n.º 163/2024, Suplemento, Série I de 2024-08-23 -/
def a271163 : Act := { key := "DL 50-B/2024", title := "Decreto-Lei n.º 50-B/2024 - Diário da República n.º 163/2024, Suplemento, Série I de 2024-08-23", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-08-23", refs := [{ act := "DL 50-B/2024", art := "3", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-08-23", refs := [] }
] }

/-- DL 52/2024: Decreto-Lei n.º 52/2024 - Diário da República n.º 168/2024, Série I de 2024-08-30 -/
def a271180 : Act := { key := "DL 52/2024", title := "Decreto-Lei n.º 52/2024 - Diário da República n.º 168/2024, Série I de 2024-08-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "2024-08-30", refs := [] }
] }

/-- DL 53/2024: Decreto-Lei n.º 53/2024 - Diário da República n.º 168/2024, Série I de 2024-08-30 -/
def a271181 : Act := { key := "DL 53/2024", title := "Decreto-Lei n.º 53/2024 - Diário da República n.º 168/2024, Série I de 2024-08-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "2024-08-30", refs := [{ act := "DL 41/2023", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "2024-08-30", refs := [] }
] }

/-- Decreto 3-A/2024: Decreto n.º 3-A/2024 - Diário da República n.º 168/2024, Suplemento, Série I de 2024-08-30 -/
def a271188 : Act := { key := "Decreto 3-A/2024", title := "Decreto n.º 3-A/2024 - Diário da República n.º 168/2024, Suplemento, Série I de 2024-08-30", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "2024-08-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "2024-08-30", refs := [] }
] }

end PtLaw.Acts