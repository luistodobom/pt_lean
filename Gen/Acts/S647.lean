import PtLaw.Basic
set_option maxRecDepth 100000
namespace PtLaw.Acts
open PtLaw

/-- RAR 32/1999: Resolução da Assembleia da República n.º 32/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209735 : Act := { key := "RAR 32/1999", title := "Resolução da Assembleia da República n.º 32/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "3", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "2", sub := "n2", ctx := "decreto" }, { act := "RAR 32/1999", art := "16", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "5", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "2", sub := "n2", ctx := "decreto" }, { act := "RAR 32/1999", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "2", sub := "n2", ctx := "decreto" }, { act := "RAR 32/1999", art := "7", sub := "n3", ctx := "decreto" }, { act := "RAR 32/1999", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "15", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "15", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "17", sub := "n1", ctx := "decreto" }, { act := "RAR 32/1999", art := "18", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "17", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "8", sub := "n1", ctx := "decreto" }, { act := "RAR 32/1999", art := "2", sub := "n2", ctx := "decreto" }, { act := "RAR 32/1999", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "17", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "5", sub := "n1", ctx := "decreto" }, { act := "RAR 32/1999", art := "21", sub := "n2", ctx := "decreto" }, { act := "RAR 32/1999", art := "11", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "17", sub := "n1", ctx := "decreto" }, { act := "RAR 32/1999", art := "18", sub := "n1", ctx := "decreto" }, { act := "RAR 32/1999", art := "12", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "19", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "16", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "17", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "19", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "12", sub := "n1", ctx := "decreto" }, { act := "RAR 32/1999", art := "12", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1999-04-21", refs := [{ act := "RAR 32/1999", art := "1", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "2", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "3", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "4", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "5", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "6", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "7", sub := "", ctx := "decreto" }, { act := "RAR 32/1999", art := "8", sub := "", ctx := "decreto" }] }
] }

/-- DL 126/1999: Decreto-Lei n.º 126/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209736 : Act := { key := "DL 126/1999", title := "Decreto-Lei n.º 126/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-21", refs := [] }
] }

/-- DL 127/1999: Decreto-Lei n.º 127/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209737 : Act := { key := "DL 127/1999", title := "Decreto-Lei n.º 127/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-21", refs := [] }
] }

/-- DL 128/1999: Decreto-Lei n.º 128/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209738 : Act := { key := "DL 128/1999", title := "Decreto-Lei n.º 128/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-04-21", refs := [] }
] }

/-- DL 129/1999: Decreto-Lei n.º 129/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209739 : Act := { key := "DL 129/1999", title := "Decreto-Lei n.º 129/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-21", refs := [] }
] }

/-- DL 130/1999: Decreto-Lei n.º 130/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209740 : Act := { key := "DL 130/1999", title := "Decreto-Lei n.º 130/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-04-21", refs := [] }
] }

/-- DL 131/1999: Decreto-Lei n.º 131/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209741 : Act := { key := "DL 131/1999", title := "Decreto-Lei n.º 131/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-21", refs := [{ act := "Lei 51/1996", art := "20", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-21", refs := [{ act := "DL 343/1998", art := "13", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-21", refs := [{ act := "DL 403/1986", art := "70", sub := "n1/b", ctx := "" }, { act := "Lei 119/2015", art := "18", sub := "", ctx := "" }, { act := "DL 343/1998", art := "5", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-21", refs := [{ act := "Lei 119/2015", art := "20", sub := "n1", ctx := "" }, { act := "DL 131/1999", art := "1", sub := "", ctx := "" }, { act := "DL 343/1998", art := "30", sub := "", ctx := "" }] }
] }

/-- DL 132/1999: Decreto-Lei n.º 132/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209742 : Act := { key := "DL 132/1999", title := "Decreto-Lei n.º 132/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1999-04-21", refs := [] }
] }

/-- DL 133/1999: Decreto-Lei n.º 133/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209743 : Act := { key := "DL 133/1999", title := "Decreto-Lei n.º 133/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-21", refs := [] }
] }

/-- DL 134/1999: Decreto-Lei n.º 134/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21. -/
def a209744 : Act := { key := "DL 134/1999", title := "Decreto-Lei n.º 134/99 - Diário da República n.º 93/1999, Série I-A de 1999-04-21.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-21", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-21", refs := [] }
] }

/-- Lei 24/1999: Lei n.º 24/99 - Diário da República n.º 94/1999, Série I-A de 1999-04-22. -/
def a209755 : Act := { key := "Lei 24/1999", title := "Lei n.º 24/99 - Diário da República n.º 94/1999, Série I-A de 1999-04-22.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-04-22", refs := [] }
] }

/-- DL 136/1999: Decreto-Lei n.º 136/99 - Diário da República n.º 94/1999, Série I-A de 1999-04-22. -/
def a209757 : Act := { key := "DL 136/1999", title := "Decreto-Lei n.º 136/99 - Diário da República n.º 94/1999, Série I-A de 1999-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "1", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "2", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "3", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "4", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "5", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "6", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "7", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "8", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "9", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "10", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "11", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "12", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "13", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "14", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "15", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "16", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "17", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "18", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "19", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "20", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "21", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "22", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "22-A", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "23", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "24", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "25", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "26", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "27", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "28", status := .revoked, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "29", status := .revoked, vigor := "1999-04-22", refs := [] }
] }

/-- DL 137/1999: Decreto-Lei n.º 137/99 - Diário da República n.º 94/1999, Série I-A de 1999-04-22. -/
def a209758 : Act := { key := "DL 137/1999", title := "Decreto-Lei n.º 137/99 - Diário da República n.º 94/1999, Série I-A de 1999-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-22", refs := [{ act := "Lei 11/1990", art := "24", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 262/1986", art := "167", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "1", sub := "", ctx := "decreto" }, { act := "Lei 11/1990", art := "6", sub := "", ctx := "" }, { act := "Lei 11/1990", art := "7", sub := "", ctx := "" }, { act := "DL 137/1999", art := "2", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "3", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "4", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "5", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "6", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "7", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "16", sub := "n4", ctx := "decreto" }, { act := "DL 137/1999", art := "16", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "17", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "18", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "8", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "9", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "4", sub := "n5", ctx := "decreto" }, { act := "DL 137/1999", art := "10", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "21", sub := "n2", ctx := "decreto" }, { act := "DL 137/1999", art := "27", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "16", sub := "n3", ctx := "decreto" }, { act := "DL 137/1999", art := "17", sub := "n3", ctx := "decreto" }, { act := "DL 137/1999", art := "18", sub := "n3", ctx := "decreto" }, { act := "DL 137/1999", art := "14", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "26", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "11", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "9", sub := "n1", ctx := "decreto" }, { act := "DL 137/1999", art := "9", sub := "n2", ctx := "decreto" }, { act := "DL 137/1999", art := "8", sub := "n1/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "12", sub := "n1", ctx := "decreto" }, { act := "DL 137/1999", art := "9", sub := "n2", ctx := "decreto" }, { act := "DL 137/1999", art := "16", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "4", sub := "n2", ctx := "decreto" }, { act := "DL 137/1999", art := "4", sub := "n4", ctx := "decreto" }, { act := "DL 137/1999", art := "9", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "11", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "1", sub := "n4", ctx := "decreto" }, { act := "DL 137/1999", art := "9", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "8", sub := "n1/a", ctx := "decreto" }, { act := "DL 137/1999", art := "6", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "14", sub := "n2", ctx := "decreto" }, { act := "DL 137/1999", art := "14", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "27", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "18", sub := "n4", ctx := "decreto" }, { act := "DL 137/1999", art := "18", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "18", sub := "n4", ctx := "decreto" }, { act := "DL 137/1999", art := "18", sub := "n5", ctx := "decreto" }, { act := "DL 137/1999", art := "26", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "10", sub := "n3", ctx := "decreto" }] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "14", sub := "n5", ctx := "decreto" }] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "14", sub := "", ctx := "decreto" }, { act := "DL 137/1999", art := "20", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "21", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 137/1999", art := "21", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1999-04-22", refs := [] }
] }

/-- DL 137-A/1999: Decreto-Lei n.º 137-A/99 - Diário da República n.º 94/1999, 1º Suplemento, Série I-A de 1999-04-22. -/
def a209764 : Act := { key := "DL 137-A/1999", title := "Decreto-Lei n.º 137-A/99 - Diário da República n.º 94/1999, 1º Suplemento, Série I-A de 1999-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 262/1986", art := "294", sub := "n1", ctx := "" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1999-04-22", refs := [] }
] }

/-- DL 137-B/1999: Decreto-Lei n.º 137-B/99 - Diário da República n.º 94/1999, 1º Suplemento, Série I-A de 1999-04-22. -/
def a209765 : Act := { key := "DL 137-B/1999", title := "Decreto-Lei n.º 137-B/99 - Diário da República n.º 94/1999, 1º Suplemento, Série I-A de 1999-04-22.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-22", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-22", refs := [{ act := "DL 349/1998", art := "8", sub := "n5", ctx := "" }, { act := "DL 349/1998", art := "11", sub := "n8/b", ctx := "" }, { act := "DL 349/1998", art := "31", sub := "n1", ctx := "" }] }
] }

/-- DL 138-A/1999: Decreto-Lei n.º 138-A/99 - Diário da República n.º 95/1999, 1º Suplemento, Série I-A de 1999-04-23. -/
def a209788 : Act := { key := "DL 138-A/1999", title := "Decreto-Lei n.º 138-A/99 - Diário da República n.º 95/1999, 1º Suplemento, Série I-A de 1999-04-23.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-23", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 138-A/1999", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 138-A/1999", art := "2", sub := "n1", ctx := "decreto" }, { act := "Lei 11/1990", art := "12", sub := "n1", ctx := "" }, { act := "Lei 11/1990", art := "12", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-23", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-23", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 138-A/1999", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 138-A/1999", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 138-A/1999", art := "5", sub := "n3", ctx := "decreto" }, { act := "DL 138-A/1999", art := "2", sub := "n1", ctx := "decreto" }, { act := "DL 138-A/1999", art := "7", sub := "n2/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 138-A/1999", art := "2", sub := "n3", ctx := "decreto" }, { act := "DL 138-A/1999", art := "3", sub := "n1", ctx := "decreto" }, { act := "DL 138-A/1999", art := "5", sub := "n1", ctx := "decreto" }, { act := "DL 138-A/1999", art := "6", sub := "n1", ctx := "decreto" }, { act := "DL 138-A/1999", art := "6", sub := "n2", ctx := "decreto" }, { act := "DL 138-A/1999", art := "6", sub := "n3", ctx := "decreto" }, { act := "Lei 11/1990", art := "24", sub := "", ctx := "" }, { act := "DL 138-A/1999", art := "3", sub := "n2", ctx := "decreto" }, { act := "DL 138-A/1999", art := "3", sub := "n5", ctx := "decreto" }, { act := "DL 138-A/1999", art := "3", sub := "n3", ctx := "decreto" }, { act := "DL 138-A/1999", art := "5", sub := "n4", ctx := "decreto" }, { act := "DL 138-A/1999", art := "5", sub := "n2", ctx := "decreto" }, { act := "DL 138-A/1999", art := "6", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 138-A/1999", art := "7", sub := "n2/c", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-04-23", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 142-A/1991", art := "339", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 138-A/1999", art := "7", sub := "", ctx := "decreto" }, { act := "DL 138-A/1999", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 262/1986", art := "384", sub := "n2/b", ctx := "" }, { act := "DL 142-A/1991", art := "346", sub := "", ctx := "" }, { act := "DL 262/1986", art := "545", sub := "", ctx := "" }, { act := "DL 262/1986", art := "384", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 262/1986", art := "385", sub := "n2", ctx := "" }, { act := "DL 142-A/1991", art := "346", sub := "", ctx := "" }, { act := "DL 138-A/1999", art := "12", sub := "n1", ctx := "decreto" }, { act := "DL 138-A/1999", art := "12", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-04-23", refs := [{ act := "DL 138-A/1999", art := "12", sub := "n6", ctx := "decreto" }, { act := "DL 138-A/1999", art := "12", sub := "n7", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-04-23", refs := [] }
] }

/-- DL 139/1999: Decreto-Lei n.º 139/99 - Diário da República n.º 96/1999, Série I-A de 1999-04-24. -/
def a209789 : Act := { key := "DL 139/1999", title := "Decreto-Lei n.º 139/99 - Diário da República n.º 96/1999, Série I-A de 1999-04-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 168/1997", art := "12", sub := "n4", ctx := "" }, { act := "DL 168/1997", art := "21", sub := "n5", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 445/1991", art := "35", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "4", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 445/1991", art := "35", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "10", sub := "n3", ctx := "" }] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 445/1991", art := "26", sub := "", ctx := "" }, { act := "DL 139/1999", art := "1", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n4", ctx := "anexo" }] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 445/1991", art := "26", sub := "n8", ctx := "" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 445/1991", art := "28", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "14", sub := "n5", ctx := "anexo" }, { act := "DL 445/1991", art := "62", sub := "n2", ctx := "" }, { act := "DL 445/1991", art := "62", sub := "n8", ctx := "" }] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "", ctx := "anexo" }, { act := "DL 139/1999", art := "6", sub := "", ctx := "anexo" }, { act := "DL 139/1999", art := "17", sub := "n2", ctx := "anexo" }, { act := "DL 139/1999", art := "17", sub := "n3", ctx := "anexo" }] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "21", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }, { act := "DL 139/1999", art := "45", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "22", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "23", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "24", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "25", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "26", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "27", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "28", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n1", ctx := "anexo" }, { act := "DL 139/1999", art := "1", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "29", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "30", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "31", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "32", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "33", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "34", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "35", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "36", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "37", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "38", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 445/1991", art := "54", sub := "", ctx := "" }, { act := "DL 139/1999", art := "9", sub := "n2", ctx := "anexo" }, { act := "DL 139/1999", art := "9", sub := "n1", ctx := "anexo" }, { act := "DL 139/1999", art := "15", sub := "n3", ctx := "anexo" }, { act := "DL 139/1999", art := "26", sub := "n1", ctx := "anexo" }, { act := "DL 139/1999", art := "26", sub := "n2", ctx := "anexo" }, { act := "DL 139/1999", art := "27", sub := "", ctx := "anexo" }, { act := "DL 328/1986", art := "36", sub := "", ctx := "" }, { act := "DL 139/1999", art := "29", sub := "", ctx := "anexo" }, { act := "DL 139/1999", art := "30", sub := "n1", ctx := "anexo" }, { act := "DL 139/1999", art := "30", sub := "n3", ctx := "anexo" }, { act := "DL 139/1999", art := "30", sub := "n4", ctx := "anexo" }, { act := "DL 139/1999", art := "30", sub := "n5", ctx := "anexo" }, { act := "DL 139/1999", art := "32", sub := "n1", ctx := "anexo" }, { act := "DL 139/1999", art := "32", sub := "n2", ctx := "anexo" }, { act := "DL 139/1999", art := "32", sub := "n3", ctx := "anexo" }, { act := "DL 139/1999", art := "34", sub := "", ctx := "anexo" }, { act := "DL 139/1999", art := "36", sub := "", ctx := "anexo" }, { act := "DL 139/1999", art := "37", sub := "n1", ctx := "anexo" }, { act := "DL 139/1999", art := "37", sub := "n2", ctx := "anexo" }, { act := "DL 139/1999", art := "37", sub := "n3", ctx := "anexo" }, { act := "DL 139/1999", art := "37", sub := "n4", ctx := "anexo" }, { act := "DL 139/1999", art := "49", sub := "n2", ctx := "anexo" }] },
    { ctx := "anexo", label := "39", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 336/1993", art := "5", sub := "n2/c", ctx := "" }, { act := "DL 445/1991", art := "54", sub := "n1/c", ctx := "" }] },
    { ctx := "anexo", label := "40", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "41", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "42", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "43", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "44", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "45", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "46", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "47", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "48", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 328/1986", art := "34", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "49", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 167/1997", art := "57", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "50", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "51", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 328/1986", art := "36", sub := "", ctx := "" }, { act := "DL 139/1999", art := "19", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "52", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "53", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "54", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "51", sub := "", ctx := "anexo" }, { act := "DL 139/1999", art := "49", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "55", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 139/1999", art := "1", sub := "n5", ctx := "anexo" }] },
    { ctx := "anexo", label := "56", status := .inForce, vigor := "1999-04-24", refs := [] },
    { ctx := "anexo", label := "57", status := .inForce, vigor := "1999-04-24", refs := [] }
] }

/-- DLR 13/1999/M: Decreto Legislativo Regional n.º 13/99/M - Diário da República n.º 96/1999, Série I-A de 1999-04-24. -/
def a209790 : Act := { key := "DLR 13/1999/M", title := "Decreto Legislativo Regional n.º 13/99/M - Diário da República n.º 96/1999, Série I-A de 1999-04-24.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-24", refs := [{ act := "DL 49/1999", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-24", refs := [] }
] }

/-- DLR 14/1999/M: Decreto Legislativo Regional n.º 14/99/M - Diário da República n.º 96/1999, Série I-A de 1999-04-24. -/
def a209791 : Act := { key := "DLR 14/1999/M", title := "Decreto Legislativo Regional n.º 14/99/M - Diário da República n.º 96/1999, Série I-A de 1999-04-24.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-24", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-04-24", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-04-24", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-04-24", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-04-24", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-04-24", refs := [] }
] }

/-- RCM 30/1999: Resolução do Conselho de Ministros n.º 30/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26. -/
def a209795 : Act := { key := "RCM 30/1999", title := "Resolução do Conselho de Ministros n.º 30/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-26", refs := [] }
] }

/-- RCM 31/1999: Resolução do Conselho de Ministros n.º 31/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26. -/
def a209796 : Act := { key := "RCM 31/1999", title := "Resolução do Conselho de Ministros n.º 31/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1999-04-26", refs := [{ act := "DL 69/1990", art := "7", sub := "", ctx := "" }] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1999-04-26", refs := [{ act := "DL 794/1976", art := "12", sub := "", ctx := "" }] }
] }

/-- DR 5/1999: Decreto Regulamentar n.º 5/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26. -/
def a209797 : Act := { key := "DR 5/1999", title := "Decreto Regulamentar n.º 5/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-04-26", refs := [{ act := "DR 44/1994", art := "13", sub := "", ctx := "" }] }
] }

/-- Portaria 282/1999: Portaria n.º 282/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26. -/
def a209798 : Act := { key := "Portaria 282/1999", title := "Portaria n.º 282/99 - Diário da República n.º 97/1999, Série I-B de 1999-04-26.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-26", refs := [{ act := "Portaria 282/1999", art := "2", sub := "e", ctx := "decreto" }, { act := "Portaria 282/1999", art := "2", sub := "f", ctx := "decreto" }, { act := "Portaria 282/1999", art := "2", sub := "g", ctx := "decreto" }, { act := "Portaria 282/1999", art := "2", sub := "h", ctx := "decreto" }, { act := "Portaria 282/1999", art := "2", sub := "l", ctx := "decreto" }, { act := "Portaria 282/1999", art := "2", sub := "m", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-04-26", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-04-26", refs := [] }
] }

/-- RCM 33/1999: Resolução do Conselho de Ministros n.º 33/99 - Diário da República n.º 98/1999, Série I-B de 1999-04-27. -/
def a209806 : Act := { key := "RCM 33/1999", title := "Resolução do Conselho de Ministros n.º 33/99 - Diário da República n.º 98/1999, Série I-B de 1999-04-27.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "68", sub := "", ctx := "decreto" }, { act := "RCM 33/1999", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-04-27", refs := [{ act := "DL 309/1993", art := "17", sub := "", ctx := "" }, { act := "RCM 33/1999", art := "9", sub := "n2", ctx := "" }, { act := "RCM 33/1999", art := "52", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "14", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "13", sub := "n1/e", ctx := "" }] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "14", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "14", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "55", sub := "", ctx := "" }, { act := "RCM 33/1999", art := "56", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "42", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "43", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "44", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "45", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "46", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "47", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "48", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "49", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "58", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "50", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "51", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "52", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "48", sub := "n8", ctx := "decreto" }] },
    { ctx := "decreto", label := "53", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "54", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "55", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "56", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "57", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "48", sub := "n8", ctx := "decreto" }] },
    { ctx := "decreto", label := "58", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "59", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "52", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "60", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "61", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "62", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "63", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "64", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "65", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "66", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "67", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "68", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "69", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "68", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "70", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "71", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "72", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "73", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "74", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "75", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "76", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "77", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "78", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "79", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "80", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "81", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "82", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "83", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "84", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "85", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "86", status := .inForce, vigor := "1999-04-27", refs := [{ act := "DL 309/1993", art := "17", sub := "n4", ctx := "" }, { act := "RCM 33/1999", art := "87", sub := "", ctx := "decreto" }, { act := "RCM 33/1999", art := "88", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "87", status := .inForce, vigor := "1999-04-27", refs := [{ act := "RCM 33/1999", art := "9", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "88", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "89", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "90", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "91", status := .inForce, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "92", status := .inForce, vigor := "1999-04-27", refs := [] }
] }

/-- Portaria 288/1999: Portaria n.º 288/99 - Diário da República n.º 98/1999, Série I-B de 1999-04-27. -/
def a209808 : Act := { key := "Portaria 288/1999", title := "Portaria n.º 288/99 - Diário da República n.º 98/1999, Série I-B de 1999-04-27.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1999-04-27", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1999-04-27", refs := [] }
] }

/-- DLR 15/1999/A: Decreto Legislativo Regional n.º 15/99/A - Diário da República n.º 100/1999, Série I-A de 1999-04-29. -/
def a209825 : Act := { key := "DLR 15/1999/A", title := "Decreto Legislativo Regional n.º 15/99/A - Diário da República n.º 100/1999, Série I-A de 1999-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-04-29", refs := [] }
] }

/-- DLR 16/1999/A: Decreto Legislativo Regional n.º 16/99/A - Diário da República n.º 100/1999, Série I-A de 1999-04-29. -/
def a209826 : Act := { key := "DLR 16/1999/A", title := "Decreto Legislativo Regional n.º 16/99/A - Diário da República n.º 100/1999, Série I-A de 1999-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-04-29", refs := [{ act := "DL 111/1987", art := "1", sub := "", ctx := "" }, { act := "DL 111/1987", art := "3", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-04-29", refs := [] }
] }

/-- DLR 17/1999/A: Decreto Legislativo Regional n.º 17/99/A - Diário da República n.º 100/1999, Série I-A de 1999-04-29. -/
def a209827 : Act := { key := "DLR 17/1999/A", title := "Decreto Legislativo Regional n.º 17/99/A - Diário da República n.º 100/1999, Série I-A de 1999-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-04-29", refs := [] }
] }

/-- DLR 15/1999/M: Decreto Legislativo Regional n.º 15/99/M - Diário da República n.º 100/1999, Série I-A de 1999-04-29. -/
def a209828 : Act := { key := "DLR 15/1999/M", title := "Decreto Legislativo Regional n.º 15/99/M - Diário da República n.º 100/1999, Série I-A de 1999-04-29.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-29", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-04-29", refs := [] }
] }

/-- DL 141/1999: Decreto-Lei n.º 141/99 - Diário da República n.º 101/1999, Série I-A de 1999-04-30. -/
def a209855 : Act := { key := "DL 141/1999", title := "Decreto-Lei n.º 141/99 - Diário da República n.º 101/1999, Série I-A de 1999-04-30.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-04-30", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-04-30", refs := [] }
] }

/-- DL 144/1999: Decreto-Lei n.º 144/99 - Diário da República n.º 101/1999, Série I-A de 1999-04-30. -/
def a209856 : Act := { key := "DL 144/1999", title := "Decreto-Lei n.º 144/99 - Diário da República n.º 101/1999, Série I-A de 1999-04-30.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-04-30", refs := [] }
] }

/-- Lei 25/1999: Lei n.º 25/99 - Diário da República n.º 102/1999, Série I-A de 1999-05-03. -/
def a209863 : Act := { key := "Lei 25/1999", title := "Lei n.º 25/99 - Diário da República n.º 102/1999, Série I-A de 1999-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-03", refs := [] }
] }

/-- Lei 26/1999: Lei n.º 26/99 - Diário da República n.º 102/1999, Série I-A de 1999-05-03. -/
def a209864 : Act := { key := "Lei 26/1999", title := "Lei n.º 26/99 - Diário da República n.º 102/1999, Série I-A de 1999-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-03", refs := [] }
] }

/-- Lei 27/1999: Lei n.º 27/99 - Diário da República n.º 102/1999, Série I-A de 1999-05-03. -/
def a209865 : Act := { key := "Lei 27/1999", title := "Lei n.º 27/99 - Diário da República n.º 102/1999, Série I-A de 1999-05-03.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-03", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-03", refs := [] }
] }

/-- DL 146/1999: Decreto-Lei n.º 146/99 - Diário da República n.º 103/1999, Série I-A de 1999-05-04. -/
def a209870 : Act := { key := "DL 146/1999", title := "Decreto-Lei n.º 146/99 - Diário da República n.º 103/1999, Série I-A de 1999-05-04.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-05-04", refs := [] }
] }

/-- DL 148/1999: Decreto-Lei n.º 148/99 - Diário da República n.º 103/1999, Série I-A de 1999-05-04. -/
def a209871 : Act := { key := "DL 148/1999", title := "Decreto-Lei n.º 148/99 - Diário da República n.º 103/1999, Série I-A de 1999-05-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "8", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "5", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "16", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "19", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "9", sub := "n5/a", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "11", sub := "a", ctx := "decreto" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "14", sub := "n1", ctx := "decreto" }, { act := "DL 148/1999", art := "16", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "19", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "18", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "16", sub := "n3", ctx := "decreto" }, { act := "DL 148/1999", art := "17", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "30", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "15", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "13", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "16", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "17", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "18", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "17", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "11", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "8", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "4", sub := "", ctx := "decreto" }, { act := "DL 148/1999", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 148/1999", art := "28", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1999-05-04", refs := [] }
] }

/-- DL 149/1999: Decreto-Lei n.º 149/99 - Diário da República n.º 103/1999, Série I-A de 1999-05-04. -/
def a209872 : Act := { key := "DL 149/1999", title := "Decreto-Lei n.º 149/99 - Diário da República n.º 103/1999, Série I-A de 1999-05-04.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-04", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-04", refs := [{ act := "DL 149/1999", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-04", refs := [] }
] }

/-- RAR 34/1999: Resolução da Assembleia da República n.º 34/99 - Diário da República n.º 104/1999, Série I-A de 1999-05-05. -/
def a209873 : Act := { key := "RAR 34/1999", title := "Resolução da Assembleia da República n.º 34/99 - Diário da República n.º 104/1999, Série I-A de 1999-05-05.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-05", refs := [{ act := "Lei 10/1990", art := "15", sub := "n4", ctx := "" }] }
] }

/-- RCM 39/1999: Resolução do Conselho de Ministros n.º 39/99 - Diário da República n.º 105/1999, Série I-B de 1999-05-06. -/
def a209884 : Act := { key := "RCM 39/1999", title := "Resolução do Conselho de Ministros n.º 39/99 - Diário da República n.º 105/1999, Série I-B de 1999-05-06.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-06", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-06", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-06", refs := [{ act := "DL 138-A/1999", art := "8", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-06", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-06", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-06", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-06", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-06", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-06", refs := [{ act := "RCM 39/1999", art := "8", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-06", refs := [] }
] }

/-- DL 150/1999: Decreto-Lei n.º 150/99 - Diário da República n.º 106/1999, Série I-A de 1999-05-07. -/
def a209917 : Act := { key := "DL 150/1999", title := "Decreto-Lei n.º 150/99 - Diário da República n.º 106/1999, Série I-A de 1999-05-07.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1999-05-07", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1999-05-07", refs := [] }
] }

/-- Portaria 311/1999: Portaria n.º 311/99 - Diário da República n.º 107/1999, Série I-B de 1999-05-08. -/
def a209922 : Act := { key := "Portaria 311/1999", title := "Portaria n.º 311/99 - Diário da República n.º 107/1999, Série I-B de 1999-05-08.", articles := [
    { ctx := "anexo", label := "1", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "2", status := .inForce, vigor := "1999-05-08", refs := [{ act := "Portaria 311/1999", art := "20", sub := "", ctx := "anexo" }] },
    { ctx := "anexo", label := "3", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "4", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "5", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "6", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "7", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "8", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "9", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "10", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "11", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "12", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "13", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "14", status := .inForce, vigor := "1999-05-08", refs := [{ act := "Portaria 311/1999", art := "5", sub := "b", ctx := "anexo" }, { act := "Portaria 311/1999", art := "5", sub := "c", ctx := "anexo" }] },
    { ctx := "anexo", label := "15", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "16", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "17", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "18", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "19", status := .inForce, vigor := "1999-05-08", refs := [] },
    { ctx := "anexo", label := "20", status := .inForce, vigor := "1999-05-08", refs := [{ act := "Portaria 311/1999", art := "4", sub := "", ctx := "anexo" }, { act := "Portaria 311/1999", art := "5", sub := "", ctx := "anexo" }] }
] }

/-- DL 151/1999: Decreto-Lei n.º 151/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10. -/
def a209924 : Act := { key := "DL 151/1999", title := "Decreto-Lei n.º 151/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "4", sub := "", ctx := "" }, { act := "DL 151/1999", art := "4", sub := "n2", ctx := "" }, { act := "DL 151/1999", art := "4", sub := "n4", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "5", sub := "", ctx := "decreto" }, { act := "DL 151/1999", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "2", sub := "n4", ctx := "decreto" }, { act := "DL 151/1999", art := "3", sub := "n1/a", ctx := "decreto" }, { act := "DL 151/1999", art := "2", sub := "n5", ctx := "decreto" }, { act := "DL 151/1999", art := "3", sub := "n1/a", ctx := "" }, { act := "DL 151/1999", art := "2", sub := "n4/a", ctx := "" }, { act := "DL 151/1999", art := "11", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "2", sub := "", ctx := "" }, { act := "DL 151/1999", art := "3", sub := "", ctx := "" }, { act := "DL 151/1999", art := "13", sub := "", ctx := "decreto" }, { act := "DL 151/1999", art := "7", sub := "n4", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "4", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-05-10", refs := [{ act := "Lei 67/1998", art := "10", sub := "n5", ctx := "" }, { act := "Lei 67/1998", art := "11", sub := "", ctx := "" }, { act := "Lei 67/1998", art := "11", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-05-10", refs := [{ act := "Lei 67/1998", art := "3", sub := "d", ctx := "" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-05-10", refs := [{ act := "Lei 67/1998", art := "17", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 151/1999", art := "9", sub := "", ctx := "" }, { act := "DL 151/1999", art := "13", sub := "", ctx := "" }] }
] }

/-- DL 152/1999: Decreto-Lei n.º 152/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10. -/
def a209925 : Act := { key := "DL 152/1999", title := "Decreto-Lei n.º 152/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-10", refs := [{ act := "DL 203/1993", art := "7", sub := "", ctx := "" }, { act := "DL 203/1993", art := "8", sub := "", ctx := "" }, { act := "DL 203/1993", art := "12", sub := "", ctx := "" }, { act := "DL 203/1993", art := "15", sub := "", ctx := "" }, { act := "DL 203/1993", art := "16", sub := "", ctx := "" }, { act := "DL 203/1993", art := "18", sub := "", ctx := "" }, { act := "DL 203/1993", art := "19", sub := "", ctx := "" }, { act := "DL 203/1993", art := "21", sub := "", ctx := "" }, { act := "DL 203/1993", art := "23", sub := "", ctx := "" }, { act := "DL 203/1993", art := "24", sub := "", ctx := "" }, { act := "DL 203/1993", art := "26", sub := "", ctx := "" }, { act := "DL 203/1993", art := "29", sub := "", ctx := "" }, { act := "DL 203/1993", art := "35", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-10", refs := [] }
] }

/-- DL 153/1999: Decreto-Lei n.º 153/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10. -/
def a209926 : Act := { key := "DL 153/1999", title := "Decreto-Lei n.º 153/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1999-05-10", refs := [] }
] }

/-- DL 155/1999: Decreto-Lei n.º 155/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10. -/
def a209927 : Act := { key := "DL 155/1999", title := "Decreto-Lei n.º 155/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-10", refs := [] }
] }

/-- DL 156/1999: Decreto-Lei n.º 156/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10. -/
def a209928 : Act := { key := "DL 156/1999", title := "Decreto-Lei n.º 156/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1999-05-10", refs := [] }
] }

/-- DL 157/1999: Decreto-Lei n.º 157/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10. -/
def a209929 : Act := { key := "DL 157/1999", title := "Decreto-Lei n.º 157/99 - Diário da República n.º 108/1999, Série I-A de 1999-05-10.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "20", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "21", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "22", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "23", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "24", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "25", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "26", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "27", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "28", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "29", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "30", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "31", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "32", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "33", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "34", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "35", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "36", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "37", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "38", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "39", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "40", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "41", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "42", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "43", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "44", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "45", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "46", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "47", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "48", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "49", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "50", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "51", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "52", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "53", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "54", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "55", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "56", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "57", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "58", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "59", status := .revoked, vigor := "1999-05-10", refs := [] },
    { ctx := "decreto", label := "60", status := .revoked, vigor := "1999-05-10", refs := [] }
] }

/-- Lei 28/1999: Lei n.º 28/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11. -/
def a209930 : Act := { key := "Lei 28/1999", title := "Lei n.º 28/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-11", refs := [] }
] }

/-- DL 158/1999: Decreto-Lei n.º 158/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11. -/
def a209931 : Act := { key := "DL 158/1999", title := "Decreto-Lei n.º 158/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-05-11", refs := [] }
] }

/-- Decreto 11/1999: Decreto n.º 11/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11. -/
def a209932 : Act := { key := "Decreto 11/1999", title := "Decreto n.º 11/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-11", refs := [{ act := "Decreto 11/1999", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 11/1999", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-11", refs := [{ act := "Decreto 11/1999", art := "2", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-11", refs := [] }
] }

/-- DL 160/1999: Decreto-Lei n.º 160/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11. -/
def a209933 : Act := { key := "DL 160/1999", title := "Decreto-Lei n.º 160/99 - Diário da República n.º 109/1999, Série I-A de 1999-05-11.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-11", refs := [{ act := "DL 323/1989", art := "7", sub := "n2", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-11", refs := [{ act := "DL 115/1998", art := "26", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1999-05-11", refs := [{ act := "DL 160/1999", art := "34", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1999-05-11", refs := [{ act := "DL 160/1999", art := "34", sub := "n1", ctx := "decreto" }] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1999-05-11", refs := [{ act := "DL 160/1999", art := "34", sub := "n3/b", ctx := "decreto" }] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1999-05-11", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1999-05-11", refs := [] }
] }

/-- Lei 29/1999: Lei n.º 29/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12. -/
def a209940 : Act := { key := "Lei 29/1999", title := "Lei n.º 29/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 29/1999", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 48/1995", art := "131", sub := "", ctx := "" }, { act := "DL 48/1995", art := "132", sub := "", ctx := "" }, { act := "DL 48/1995", art := "133", sub := "", ctx := "" }, { act := "DL 48/1995", art := "164", sub := "", ctx := "" }, { act := "DL 48/1995", art := "158", sub := "", ctx := "" }, { act := "DL 48/1995", art := "159", sub := "", ctx := "" }, { act := "DL 48/1995", art := "160", sub := "", ctx := "" }, { act := "DL 48/1995", art := "161", sub := "", ctx := "" }, { act := "Lei 29/1999", art := "163", sub := "", ctx := "decreto" }, { act := "Lei 29/1999", art := "165", sub := "", ctx := "decreto" }, { act := "Lei 29/1999", art := "166", sub := "", ctx := "decreto" }, { act := "Lei 29/1999", art := "167", sub := "", ctx := "decreto" }, { act := "DL 48/1995", art := "239", sub := "", ctx := "" }, { act := "DL 48/1995", art := "240", sub := "", ctx := "" }, { act := "DL 48/1995", art := "241", sub := "", ctx := "" }, { act := "DL 48/1995", art := "243", sub := "", ctx := "" }, { act := "DL 48/1995", art := "244", sub := "", ctx := "" }, { act := "DL 48/1995", art := "245", sub := "", ctx := "" }, { act := "DL 48/1995", art := "299", sub := "", ctx := "" }, { act := "DL 48/1995", art := "300", sub := "", ctx := "" }, { act := "DL 48/1995", art := "301", sub := "", ctx := "" }, { act := "DL 48/1995", art := "372", sub := "", ctx := "" }, { act := "DL 48/1995", art := "373", sub := "", ctx := "" }, { act := "DL 48/1995", art := "374", sub := "", ctx := "" }, { act := "DL 28/1984", art := "37", sub := "", ctx := "" }, { act := "DL 48/1995", art := "272", sub := "", ctx := "" }, { act := "DL 15/1993", art := "21", sub := "", ctx := "" }, { act := "DL 15/1993", art := "22", sub := "", ctx := "" }, { act := "DL 15/1993", art := "23", sub := "", ctx := "" }, { act := "DL 15/1993", art := "25", sub := "", ctx := "" }, { act := "DL 15/1993", art := "26", sub := "", ctx := "" }, { act := "DL 15/1993", art := "28", sub := "", ctx := "" }, { act := "DL 325/1995", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 454/1991", art := "1-A", sub := "n3", ctx := "" }] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 29/1999", art := "3", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 29/1999", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 29/1999", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 29/1999", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 29/1999", art := "7", sub := "", ctx := "decreto" }, { act := "Lei 29/1999", art := "7", sub := "d", ctx := "decreto" }] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 29/1999", art := "7", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-05-12", refs := [] }
] }

/-- Decreto 12/1999: Decreto n.º 12/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12. -/
def a209942 : Act := { key := "Decreto 12/1999", title := "Decreto n.º 12/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Decreto 12/1999", art := "1", sub := "n2", ctx := "decreto" }, { act := "Decreto 12/1999", art := "4", sub := "", ctx := "decreto" }, { act := "Decreto 12/1999", art := "5", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Decreto 12/1999", art := "1", sub := "", ctx := "decreto" }, { act := "Decreto 12/1999", art := "12", sub := "", ctx := "decreto" }] }
] }

/-- Decreto 13/1999: Decreto n.º 13/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12. -/
def a209943 : Act := { key := "Decreto 13/1999", title := "Decreto n.º 13/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-12", refs := [] }
] }

/-- DL 161/1999: Decreto-Lei n.º 161/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12. -/
def a209944 : Act := { key := "DL 161/1999", title := "Decreto-Lei n.º 161/99 - Diário da República n.º 110/1999, Série I-A de 1999-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 155/1992", art := "56", sub := "", ctx := "" }, { act := "DL 155/1992", art := "57", sub := "", ctx := "" }, { act := "DL 155/1992", art := "57", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-12", refs := [{ act := "Lei 98/1997", art := "2", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 161/1999", art := "33", sub := "n1", ctx := "decreto" }, { act := "DL 161/1999", art := "33", sub := "n6", ctx := "decreto" }] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 155/1992", art := "7", sub := "n3", ctx := "" }, { act := "Lei 10-B/1996", art := "7", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "12", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "13", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 155/1992", art := "32", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "14", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 459/1982", art := "4", sub := "n9", ctx := "" }] },
    { ctx := "decreto", label := "15", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "16", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 161/1999", art := "41", sub := "n2", ctx := "decreto" }] },
    { ctx := "decreto", label := "17", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "18", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "19", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 161/1999", art := "2", sub := "n1", ctx := "" }, { act := "DL 324/1980", art := "6", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "20", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 154/1991", art := "109-A", sub := "", ctx := "" }, { act := "DL 154/1991", art := "284", sub := "", ctx := "" }, { act := "DL 154/1991", art := "284-A", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "21", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "22", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "23", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "24", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "25", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "26", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "27", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "28", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "29", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 131/1993", art := "1", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "30", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 192/1985", art := "2", sub := "n1", ctx := "" }, { act := "DL 115-A/1998", art := "2", sub := "", ctx := "" }] },
    { ctx := "decreto", label := "31", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "32", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "33", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "34", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "35", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "36", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "37", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "38", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 363/1991", art := "5", sub := "", ctx := "" }, { act := "DL 363/1991", art := "4", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "39", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 297/1987", art := "1", sub := "", ctx := "" }, { act := "DL 297/1987", art := "5", sub := "", ctx := "" }, { act := "DL 427/1989", art := "21", sub := "n1", ctx := "" }] },
    { ctx := "decreto", label := "40", status := .inForce, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "41", status := .inForce, vigor := "1999-05-12", refs := [{ act := "DL 161/1999", art := "16", sub := "", ctx := "decreto" }] }
] }

/-- DRR 7/1999/A: Decreto Regulamentar Regional n.º 7/99/A - Diário da República n.º 110/1999, Série I-B de 1999-05-12. -/
def a209966 : Act := { key := "DRR 7/1999/A", title := "Decreto Regulamentar Regional n.º 7/99/A - Diário da República n.º 110/1999, Série I-B de 1999-05-12.", articles := [
    { ctx := "decreto", label := "1", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "2", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "3", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "4", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "5", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "6", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "7", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "8", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "9", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "10", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "11", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "12", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "13", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "14", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "15", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "16", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "17", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "18", status := .revoked, vigor := "1999-05-12", refs := [] },
    { ctx := "decreto", label := "19", status := .revoked, vigor := "1999-05-12", refs := [] }
] }

/-- Lei 30/1999: Lei n.º 30/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13. -/
def a209971 : Act := { key := "Lei 30/1999", title := "Lei n.º 30/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-13", refs := [] }
] }

/-- Lei 31/1999: Lei n.º 31/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13. -/
def a209972 : Act := { key := "Lei 31/1999", title := "Lei n.º 31/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-13", refs := [] }
] }

/-- Decreto 14/1999: Decreto n.º 14/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13. -/
def a209973 : Act := { key := "Decreto 14/1999", title := "Decreto n.º 14/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "1", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "2", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "3", status := .inForce, vigor := "1999-05-13", refs := [{ act := "Decreto 14/1999", art := "1", sub := "", ctx := "decreto" }] },
    { ctx := "decreto", label := "4", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "5", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "6", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "7", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "8", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "9", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "10", status := .inForce, vigor := "1999-05-13", refs := [] },
    { ctx := "decreto", label := "11", status := .inForce, vigor := "1999-05-13", refs := [] }
] }

/-- DL 163/1999: Decreto-Lei n.º 163/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13. -/
def a209974 : Act := { key := "DL 163/1999", title := "Decreto-Lei n.º 163/99 - Diário da República n.º 111/1999, Série I-A de 1999-05-13.", articles := [
    { ctx := "decreto", label := "único", status := .inForce, vigor := "1999-05-13", refs := [] }
] }

end PtLaw.Acts