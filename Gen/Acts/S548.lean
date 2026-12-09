import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- Lei 27/1991: Lei n.º 27/91 - Diário da República n.º 162/1991, Série I-A de 1991-07-17. -/
def a180507 : Act := { key := "Lei 27/1991", title := "Lei n.º 27/91 - Diário da República n.º 162/1991, Série I-A de 1991-07-17.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "66", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "67", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "70", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "85", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "87", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "89", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "93", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "99", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "108", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "109", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "111", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "112", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "116", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "117", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "119", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "120", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "121", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "124", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "126", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "127", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "130", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "139", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "142", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "145", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "153", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "162", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "174", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "180", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "184", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "202", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "205", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "206", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "207", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "209", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "249", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "286", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "310", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "342", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "346", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "352", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "376", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "384", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "391", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "395", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "396", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "410", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "415", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "424", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "431", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "438", status := .revoked, vigor := "1991-07-17", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-17", refs := [] }
] }

/-- Lei 29/1991: Lei n.º 29/91 - Diário da República n.º 162/1991, Série I-A de 1991-07-17. -/
def a180508 : Act := { key := "Lei 29/1991", title := "Lei n.º 29/91 - Diário da República n.º 162/1991, Série I-A de 1991-07-17.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-07-17", refs := [] }
] }

/-- DL 256/1991: Decreto-Lei n.º 256/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180509 : Act := { key := "DL 256/1991", title := "Decreto-Lei n.º 256/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-18", refs := [] }
] }

/-- DLR 18/1991/M: Decreto Legislativo Regional n.º 18/91/M - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180510 : Act := { key := "DLR 18/1991/M", title := "Decreto Legislativo Regional n.º 18/91/M - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-18", refs := [] }
] }

/-- DL 259/1991: Decreto-Lei n.º 259/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180511 : Act := { key := "DL 259/1991", title := "Decreto-Lei n.º 259/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-07-18", refs := [] }
] }

/-- DL 258/1991: Decreto-Lei n.º 258/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180512 : Act := { key := "DL 258/1991", title := "Decreto-Lei n.º 258/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-18", refs := [] }
] }

/-- DL 257/1991: Decreto-Lei n.º 257/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180513 : Act := { key := "DL 257/1991", title := "Decreto-Lei n.º 257/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "1525", status := .inForce, vigor := "1991-07-18", refs := [] }
] }

/-- DL 255/1991: Decreto-Lei n.º 255/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180514 : Act := { key := "DL 255/1991", title := "Decreto-Lei n.º 255/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-18", refs := [{ act := "DL 323/1989", art := "5", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-18", refs := [] }
] }

/-- DL 254/1991: Decreto-Lei n.º 254/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180515 : Act := { key := "DL 254/1991", title := "Decreto-Lei n.º 254/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-18", refs := [] }
] }

/-- DL 253/1991: Decreto-Lei n.º 253/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18. -/
def a180516 : Act := { key := "DL 253/1991", title := "Decreto-Lei n.º 253/91 - Diário da República n.º 163/1991, Série I-A de 1991-07-18.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-07-18", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-18", refs := [{ act := "Lei 65/1990", art := "9", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-18", refs := [] }
] }

/-- DRR 21/1991/A: Decreto Regulamentar Regional n.º 21/91/A - Diário da República n.º 164/1991, Série I-B de 1991-07-19. -/
def a180521 : Act := { key := "DRR 21/1991/A", title := "Decreto Regulamentar Regional n.º 21/91/A - Diário da República n.º 164/1991, Série I-B de 1991-07-19.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-07-19", refs := [{ act := "DRR 21/1991/A", art := "15", sub := "", ctx := "decreto" }, { act := "DRR 21/1991/A", art := "3", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1991-07-19", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1991-07-19", refs := [] }
] }

/-- Lei 30/1991: Lei n.º 30/91 - Diário da República n.º 165/1991, Série I-A de 1991-07-20. -/
def a180523 : Act := { key := "Lei 30/1991", title := "Lei n.º 30/91 - Diário da República n.º 165/1991, Série I-A de 1991-07-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-20", refs := [{ act := "DL 47413/1966", art := "8", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-20", refs := [] }
] }

/-- Lei 32/1991: Lei n.º 32/91 - Diário da República n.º 165/1991, Série I-A de 1991-07-20. -/
def a180524 : Act := { key := "Lei 32/1991", title := "Lei n.º 32/91 - Diário da República n.º 165/1991, Série I-A de 1991-07-20.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-20", refs := [] }
] }

/-- Lei 31/1991: Lei n.º 31/91 - Diário da República n.º 165/1991, Série I-A de 1991-07-20. -/
def a180525 : Act := { key := "Lei 31/1991", title := "Lei n.º 31/91 - Diário da República n.º 165/1991, Série I-A de 1991-07-20.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-07-20", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-07-20", refs := [] }
] }

/-- DR 37/1991: Decreto Regulamentar n.º 37/91 - Diário da República n.º 167/1991, Série I-B de 1991-07-23. -/
def a180530 : Act := { key := "DR 37/1991", title := "Decreto Regulamentar n.º 37/91 - Diário da República n.º 167/1991, Série I-B de 1991-07-23.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-23", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-23", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-23", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-07-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-07-23", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-07-23", refs := [] }
] }

/-- Portaria 723/1991: Portaria n.º 723/91 - Diário da República n.º 168/1991, Série I-B de 1991-07-24. -/
def a180538 : Act := { key := "Portaria 723/1991", title := "Portaria n.º 723/91 - Diário da República n.º 168/1991, Série I-B de 1991-07-24.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-07-24", refs := [] }
] }

/-- DL 260/1991: Decreto-Lei n.º 260/91 - Diário da República n.º 169/1991, Série I-A de 1991-07-25. -/
def a180540 : Act := { key := "DL 260/1991", title := "Decreto-Lei n.º 260/91 - Diário da República n.º 169/1991, Série I-A de 1991-07-25.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "86", status := .revoked, vigor := "1991-07-25", refs := [] }
] }

/-- Decreto 47/1991: Decreto n.º 47/91 - Diário da República n.º 169/1991, Série I-A de 1991-07-25. -/
def a180541 : Act := { key := "Decreto 47/1991", title := "Decreto n.º 47/91 - Diário da República n.º 169/1991, Série I-A de 1991-07-25.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-25", refs := [] }
] }

/-- DL 261/1991: Decreto-Lei n.º 261/91 - Diário da República n.º 169/1991, Série I-A de 1991-07-25. -/
def a180542 : Act := { key := "DL 261/1991", title := "Decreto-Lei n.º 261/91 - Diário da República n.º 169/1991, Série I-A de 1991-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-07-25", refs := [] }
] }

/-- DL 261-B/1991: Decreto-Lei n.º 261-B/91 - Diário da República n.º 169/1991, 1º Suplemento, Série I-A de 1991-07-25. -/
def a180543 : Act := { key := "DL 261-B/1991", title := "Decreto-Lei n.º 261-B/91 - Diário da República n.º 169/1991, 1º Suplemento, Série I-A de 1991-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-25", refs := [{ act := "DL 141/1990", art := "39", sub := "n1", ctx := "" }, { act := "DL 141/1990", art := "39", sub := "n3", ctx := "" }, { act := "DL 141/1990", art := "71", sub := "", ctx := "" }, { act := "DL 141/1990", art := "89", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-07-25", refs := [{ act := "DL 141/1990", art := "44", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-07-25", refs := [{ act := "DL 141/1990", art := "77", sub := "n1/a", ctx := "" }, { act := "DL 141/1990", art := "77", sub := "n1/d", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-07-25", refs := [{ act := "DL 261-B/1991", art := "45", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "58", sub := "n2", ctx := "decreto" }, { act := "DL 261-B/1991", art := "15", sub := "n2", ctx := "decreto" }, { act := "DL 261-B/1991", art := "42", sub := "n2", ctx := "decreto" }, { act := "DL 261-B/1991", art := "48", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "56", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "43", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "44", sub := "n3", ctx := "decreto" }, { act := "DL 261-B/1991", art := "49", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "53", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "54", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "55", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "60", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "61", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "76", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "80", sub := "", ctx := "decreto" }, { act := "DL 261-B/1991", art := "94", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-07-25", refs := [{ act := "DL 141/1990", art := "38", sub := "", ctx := "" }, { act := "DL 141/1990", art := "85", sub := "", ctx := "" }, { act := "DL 141/1990", art := "86", sub := "", ctx := "" }, { act := "DL 141/1990", art := "74", sub := "n2", ctx := "" }, { act := "DL 141/1990", art := "78", sub := "n2", ctx := "" }, { act := "DL 141/1990", art := "82", sub := "", ctx := "" }, { act := "DL 141/1990", art := "59", sub := "", ctx := "" }, { act := "DL 141/1990", art := "44", sub := "n1/a", ctx := "" }, { act := "DL 141/1990", art := "44", sub := "n1/b", ctx := "" }, { act := "DL 141/1990", art := "88", sub := "n2", ctx := "" }, { act := "DL 141/1990", art := "70", sub := "", ctx := "" }, { act := "DL 141/1990", art := "90", sub := "", ctx := "" }] }
] }

/-- DL 261-A/1991: Decreto-Lei n.º 261-A/91 - Diário da República n.º 169/1991, 1º Suplemento, Série I-A de 1991-07-25. -/
def a180544 : Act := { key := "DL 261-A/1991", title := "Decreto-Lei n.º 261-A/91 - Diário da República n.º 169/1991, 1º Suplemento, Série I-A de 1991-07-25.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-07-25", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-07-25", refs := [] }
] }

/-- DL 263/1991: Decreto-Lei n.º 263/91 - Diário da República n.º 170/1991, Série I-A de 1991-07-26. -/
def a180545 : Act := { key := "DL 263/1991", title := "Decreto-Lei n.º 263/91 - Diário da República n.º 170/1991, Série I-A de 1991-07-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-26", refs := [] }
] }

/-- DL 264/1991: Decreto-Lei n.º 264/91 - Diário da República n.º 170/1991, Série I-A de 1991-07-26. -/
def a180546 : Act := { key := "DL 264/1991", title := "Decreto-Lei n.º 264/91 - Diário da República n.º 170/1991, Série I-A de 1991-07-26.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-07-26", refs := [] }
] }

/-- RAR 18/1991: Resolução da Assembleia da República n.º 18/91 - Diário da República n.º 170/1991, 1º Suplemento, Série I-A de 1991-07-26. -/
def a180551 : Act := { key := "RAR 18/1991", title := "Resolução da Assembleia da República n.º 18/91 - Diário da República n.º 170/1991, 1º Suplemento, Série I-A de 1991-07-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "2", sub := "a", ctx := "decreto" }, { act := "RAR 18/1991", art := "2", sub := "i", ctx := "decreto" }, { act := "RAR 18/1991", art := "2", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "n4", ctx := "decreto" }, { act := "RAR 18/1991", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "22", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "23", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "24", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "32", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "28", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "29", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "32", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "1", sub := "b", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "21", sub := "n2", ctx := "decreto" }, { act := "RAR 18/1991", art := "9", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "25", sub := "n1", ctx := "decreto" }, { act := "RAR 18/1991", art := "27", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "25", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "28", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "21", sub := "n3", ctx := "decreto" }, { act := "RAR 18/1991", art := "21", sub := "n4", ctx := "decreto" }, { act := "RAR 18/1991", art := "21", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "28", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "30", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "32", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "21", sub := "n4", ctx := "decreto" }, { act := "RAR 18/1991", art := "30", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "21", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1991-07-26", refs := [{ act := "RAR 18/1991", art := "2", sub := "b", ctx := "decreto" }, { act := "RAR 18/1991", art := "9", sub := "n2", ctx := "decreto" }, { act := "RAR 18/1991", art := "21", sub := "n4", ctx := "decreto" }, { act := "RAR 18/1991", art := "13", sub := "n3", ctx := "decreto" }, { act := "RAR 18/1991", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "17", sub := "n1", ctx := "decreto" }, { act := "RAR 18/1991", art := "18", sub := "n4", ctx := "decreto" }, { act := "RAR 18/1991", art := "20", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "20", sub := "d", ctx := "decreto" }, { act := "RAR 18/1991", art := "20", sub := "e", ctx := "decreto" }, { act := "RAR 18/1991", art := "24", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "25", sub := "b", ctx := "decreto" }, { act := "RAR 18/1991", art := "25", sub := "c", ctx := "decreto" }, { act := "RAR 18/1991", art := "25", sub := "n2", ctx := "decreto" }, { act := "RAR 18/1991", art := "25", sub := "n4", ctx := "decreto" }, { act := "RAR 18/1991", art := "29", sub := "n1", ctx := "decreto" }, { act := "RAR 18/1991", art := "29", sub := "n4", ctx := "decreto" }, { act := "RAR 18/1991", art := "31", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "32", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "278", sub := "", ctx := "decreto" }, { act := "RAR 18/1991", art := "33", sub := "", ctx := "decreto" }] }
] }

/-- RAR 19/1991: Resolução da Assembleia da República n.º 19/91 - Diário da República n.º 170/1991, 1º Suplemento, Série I-A de 1991-07-26. -/
def a180552 : Act := { key := "RAR 19/1991", title := "Resolução da Assembleia da República n.º 19/91 - Diário da República n.º 170/1991, 1º Suplemento, Série I-A de 1991-07-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-07-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-07-26", refs := [] }
] }

/-- Lei 34/1991: Lei n.º 34/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180553 : Act := { key := "Lei 34/1991", title := "Lei n.º 34/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 40/1991: Lei n.º 40/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180554 : Act := { key := "Lei 40/1991", title := "Lei n.º 40/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 37/1991: Lei n.º 37/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180555 : Act := { key := "Lei 37/1991", title := "Lei n.º 37/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 39/1991: Lei n.º 39/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180556 : Act := { key := "Lei 39/1991", title := "Lei n.º 39/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-27", refs := [{ act := "Lei 6/1985", art := "30", sub := "", ctx := "" }, { act := "Lei 39/1991", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 38/1991: Lei n.º 38/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180557 : Act := { key := "Lei 38/1991", title := "Lei n.º 38/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 33/1991: Lei n.º 33/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180558 : Act := { key := "Lei 33/1991", title := "Lei n.º 33/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "único", status := .revoked, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 43/1991: Lei n.º 43/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180559 : Act := { key := "Lei 43/1991", title := "Lei n.º 43/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 42/1991: Lei n.º 42/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180560 : Act := { key := "Lei 42/1991", title := "Lei n.º 42/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 41/1991: Lei n.º 41/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180561 : Act := { key := "Lei 41/1991", title := "Lei n.º 41/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 35/1991: Lei n.º 35/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180562 : Act := { key := "Lei 35/1991", title := "Lei n.º 35/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1991-07-27", refs := [] }
] }

/-- Lei 36/1991: Lei n.º 36/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27. -/
def a180563 : Act := { key := "Lei 36/1991", title := "Lei n.º 36/91 - Diário da República n.º 171/1991, Série I-A de 1991-07-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-07-27", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-27", refs := [] }
] }

/-- DR 38/1991: Decreto Regulamentar n.º 38/91 - Diário da República n.º 172/1991, Série I-B de 1991-07-29. -/
def a180564 : Act := { key := "DR 38/1991", title := "Decreto Regulamentar n.º 38/91 - Diário da República n.º 172/1991, Série I-B de 1991-07-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1991-07-29", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1991-07-29", refs := [] }
] }

/-- DL 264-A/1991: Decreto-Lei n.º 264-A/91 - Diário da República n.º 172/1991, 1º Suplemento, Série I-A de 1991-07-29. -/
def a180565 : Act := { key := "DL 264-A/1991", title := "Decreto-Lei n.º 264-A/91 - Diário da República n.º 172/1991, 1º Suplemento, Série I-A de 1991-07-29.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1991-07-29", refs := [{ act := "DL 321/1985", art := "4", sub := "n7", ctx := "" }, { act := "DL 321/1985", art := "4", sub := "n8", ctx := "" }, { act := "DL 213/1991", art := "1", sub := "", ctx := "" }] }
] }

/-- DLR 19/1991/M: Decreto Legislativo Regional n.º 19/91/M - Diário da República n.º 173/1991, Série I-A de 1991-07-30. -/
def a180567 : Act := { key := "DLR 19/1991/M", title := "Decreto Legislativo Regional n.º 19/91/M - Diário da República n.º 173/1991, Série I-A de 1991-07-30.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1991-07-30", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1991-07-30", refs := [] }
] }

/-- DRR 22/1991/A: Decreto Regulamentar Regional n.º 22/91/A - Diário da República n.º 175/1991, 1º Suplemento, Série I-B de 1991-08-01. -/
def a180590 : Act := { key := "DRR 22/1991/A", title := "Decreto Regulamentar Regional n.º 22/91/A - Diário da República n.º 175/1991, 1º Suplemento, Série I-B de 1991-08-01.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-01", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-01", refs := [] }
] }

/-- DRR 13/1991/M: Decreto Regulamentar Regional n.º 13/91/M - Diário da República n.º 176/1991, Série I-B de 1991-08-02. -/
def a180591 : Act := { key := "DRR 13/1991/M", title := "Decreto Regulamentar Regional n.º 13/91/M - Diário da República n.º 176/1991, Série I-B de 1991-08-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-08-02", refs := [] }
] }

/-- Lei 44/1991: Lei n.º 44/91 - Diário da República n.º 176/1991, Série I-A de 1991-08-02. -/
def a180599 : Act := { key := "Lei 44/1991", title := "Lei n.º 44/91 - Diário da República n.º 176/1991, Série I-A de 1991-08-02.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1991-08-02", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1991-08-02", refs := [] }
] }

/-- Portaria 746/1991: Portaria n.º 746/91 - Diário da República n.º 176/1991, Série I-B de 1991-08-02. -/
def a180600 : Act := { key := "Portaria 746/1991", title := "Portaria n.º 746/91 - Diário da República n.º 176/1991, Série I-B de 1991-08-02.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1991-08-02", refs := [{ act := "DL 346/1990", art := "2", sub := "e", ctx := "" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1991-08-02", refs := [{ act := "DL 346/1990", art := "17", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1991-08-02", refs := [{ act := "DL 346/1990", art := "14", sub := "n2", ctx := "" }, { act := "DL 346/1990", art := "14", sub := "n4", ctx := "" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1991-08-02", refs := [] }
] }

/-- Portaria 748/1991: Portaria n.º 748/91 - Diário da República n.º 176/1991, Série I-B de 1991-08-02. -/
def a180601 : Act := { key := "Portaria 748/1991", title := "Portaria n.º 748/91 - Diário da República n.º 176/1991, Série I-B de 1991-08-02.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1991-08-02", refs := [{ act := "DL 346/1990", art := "5", sub := "", ctx := "" }, { act := "DL 346/1990", art := "6", sub := "", ctx := "" }, { act := "DL 346/1990", art := "6", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1991-08-02", refs := [{ act := "Portaria 748/1991", art := "7", sub := "", ctx := "anexo" }, { act := "Portaria 748/1991", art := "9", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1991-08-02", refs := [{ act := "Portaria 748/1991", art := "6", sub := "", ctx := "anexo" }, { act := "Portaria 748/1991", art := "4", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1991-08-02", refs := [{ act := "Portaria 748/1991", art := "9", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1991-08-02", refs := [{ act := "Portaria 748/1991", art := "9", sub := "", ctx := "anexo" }, { act := "Portaria 748/1991", art := "11", sub := "", ctx := "anexo" }, { act := "Portaria 748/1991", art := "16", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1991-08-02", refs := [{ act := "Portaria 748/1991", art := "13", sub := "n3", ctx := "anexo" }, { act := "Portaria 748/1991", art := "17", sub := "n1", ctx := "anexo" }, { act := "Lei 88/1989", art := "8", sub := "n2", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1991-08-02", refs := [{ act := "Portaria 748/1991", art := "9", sub := "n2", ctx := "anexo" }, { act := "Portaria 748/1991", art := "4", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1991-08-02", refs := [{ act := "Portaria 748/1991", art := "17", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1991-08-02", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1991-08-02", refs := [] }
] }

/-- Lei 48/1991: Lei n.º 48/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03. -/
def a180603 : Act := { key := "Lei 48/1991", title := "Lei n.º 48/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-08-03", refs := [] }
] }

/-- Lei 45/1991: Lei n.º 45/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03. -/
def a180604 : Act := { key := "Lei 45/1991", title := "Lei n.º 45/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "60", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "61", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "62", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "63", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "65", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "66", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "67", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "68", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "69", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "70", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "71", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "72", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "73", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "74", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "75", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "76", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "77", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "78", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "79", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "80", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "81", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "82", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "83", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "84", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "85", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "86", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "87", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "88", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "89", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "90", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "91", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "92", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "93", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "94", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "95", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "96", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "97", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "98", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "99", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "100", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "101", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "102", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "103", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "104", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "105", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "106", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "107", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "108", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "109", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "110", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "111", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "112", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "113", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "114", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "115", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "116", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "117", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "118", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "119", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "120", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "121", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "122", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "123", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "124", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "125", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "126", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "127", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "128", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "129", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "130", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "131", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "132", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "133", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "134", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "135", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "136", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "137", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "138", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "139", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "140", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "141", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "142", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "143", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "144", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "145", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "146", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "147", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "148", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "149", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "150", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "151", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "152", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "153", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "154", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "155", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "156", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "157", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "158", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "159", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "160", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "161", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "162", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "163", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "164", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "165", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "166", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "167", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "168", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "169", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "170", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "171", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "172", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "173", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "174", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "175", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "176", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "177", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "178", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "179", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "180", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "181", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "182", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "183", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "184", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "185", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "186", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "187", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "188", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "189", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "190", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "191", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "192", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "193", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "194", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "195", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "196", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "197", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "198", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "199", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "200", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "201", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "202", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "203", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "204", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "205", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "206", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "207", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "208", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "209", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "210", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "211", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "212", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "213", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "214", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "215", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "216", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "217", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "218", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "219", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "220", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "221", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "222", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "223", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "224", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "225", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "226", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "227", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "228", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "229", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "230", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "231", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "232", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "233", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "234", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "235", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "236", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "237", status := .revoked, vigor := "1991-08-03", refs := [] }
] }

/-- Lei 49/1991: Lei n.º 49/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03. -/
def a180605 : Act := { key := "Lei 49/1991", title := "Lei n.º 49/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-08-03", refs := [] }
] }

/-- Lei 50/1991: Lei n.º 50/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03. -/
def a180606 : Act := { key := "Lei 50/1991", title := "Lei n.º 50/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-08-03", refs := [{ act := "DL 102/2008", art := "21", sub := "h", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-08-03", refs := [{ act := "Lei 50/1991", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-08-03", refs := [{ act := "DL 376-A/1989", art := "35", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-08-03", refs := [] }
] }

/-- Lei 46/1991: Lei n.º 46/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03. -/
def a180607 : Act := { key := "Lei 46/1991", title := "Lei n.º 46/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "64", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "106", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-03", refs := [] }
] }

/-- Lei 47/1991: Lei n.º 47/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03. -/
def a180608 : Act := { key := "Lei 47/1991", title := "Lei n.º 47/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-08-03", refs := [] }
] }

/-- Lei 51/1991: Lei n.º 51/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03. -/
def a180609 : Act := { key := "Lei 51/1991", title := "Lei n.º 51/91 - Diário da República n.º 177/1991, Série I-A de 1991-08-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-08-03", refs := [{ act := "Lei 51/1991", art := "14", sub := "", ctx := "decreto" }, { act := "Lei 51/1991", art := "1", sub := "", ctx := "decreto" }, { act := "Lei 51/1991", art := "5", sub := "", ctx := "decreto" }, { act := "Lei 51/1991", art := "7", sub := "", ctx := "decreto" }, { act := "Lei 51/1991", art := "8", sub := "", ctx := "decreto" }, { act := "Lei 51/1991", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-08-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-08-03", refs := [] }
] }

/-- Portaria 749/1991: Portaria n.º 749/91 - Diário da República n.º 178/1991, Série I-B de 1991-08-05. -/
def a180619 : Act := { key := "Portaria 749/1991", title := "Portaria n.º 749/91 - Diário da República n.º 178/1991, Série I-B de 1991-08-05.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1991-08-05", refs := [{ act := "Portaria 749/1991", art := "10", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1991-08-05", refs := [{ act := "Portaria 749/1991", art := "4", sub := "", ctx := "anexo" }, { act := "Portaria 749/1991", art := "5", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1991-08-05", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1991-08-05", refs := [] }
] }

/-- Lei 52/1991: Lei n.º 52/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06. -/
def a180629 : Act := { key := "Lei 52/1991", title := "Lei n.º 52/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-08-06", refs := [{ act := "Lei 82-E/2014", art := "74", sub := "n1/c", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-08-06", refs := [] }
] }

/-- DL 266/1991: Decreto-Lei n.º 266/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06. -/
def a180630 : Act := { key := "DL 266/1991", title := "Decreto-Lei n.º 266/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-08-06", refs := [] }
] }

/-- RAR 21/1991: Resolução da Assembleia da República n.º 21/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06. -/
def a180635 : Act := { key := "RAR 21/1991", title := "Resolução da Assembleia da República n.º 21/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "20", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "5", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "12", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "13", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "21", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "22", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "21", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "22", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "23", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "20", sub := "", ctx := "decreto" }, { act := "RAR 21/1991", art := "34", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1991-08-06", refs := [{ act := "RAR 21/1991", art := "31", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1991-08-06", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1991-08-06", refs := [] }
] }

/-- DL 268/1991: Decreto-Lei n.º 268/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06. -/
def a180636 : Act := { key := "DL 268/1991", title := "Decreto-Lei n.º 268/91 - Diário da República n.º 179/1991, Série I-A de 1991-08-06.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "61", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-08-06", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-08-06", refs := [] }
] }

/-- DL 273/1991: Decreto-Lei n.º 273/91 - Diário da República n.º 180/1991, Série I-A de 1991-08-07. -/
def a180666 : Act := { key := "DL 273/1991", title := "Decreto-Lei n.º 273/91 - Diário da República n.º 180/1991, Série I-A de 1991-08-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-08-07", refs := [] }
] }

/-- DLR 20/1991/M: Decreto Legislativo Regional n.º 20/91/M - Diário da República n.º 180/1991, Série I-A de 1991-08-07. -/
def a180667 : Act := { key := "DLR 20/1991/M", title := "Decreto Legislativo Regional n.º 20/91/M - Diário da República n.º 180/1991, Série I-A de 1991-08-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-07", refs := [] }
] }

/-- DLR 21/1991/M: Decreto Legislativo Regional n.º 21/91/M - Diário da República n.º 180/1991, Série I-A de 1991-08-07. -/
def a180670 : Act := { key := "DLR 21/1991/M", title := "Decreto Legislativo Regional n.º 21/91/M - Diário da República n.º 180/1991, Série I-A de 1991-08-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1991-08-07", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1991-08-07", refs := [] }
] }

/-- RAR 22/1991: Resolução da Assembleia da República n.º 22/91 - Diário da República n.º 180/1991, Série I-A de 1991-08-07. -/
def a180677 : Act := { key := "RAR 22/1991", title := "Resolução da Assembleia da República n.º 22/91 - Diário da República n.º 180/1991, Série I-A de 1991-08-07.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1991-08-07", refs := [{ act := "RAR 22/1991", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1991-08-07", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1991-08-07", refs := [] }
] }

end PtLaw.Acts