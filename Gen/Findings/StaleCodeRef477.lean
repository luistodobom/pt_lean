import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S477
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 177/1986 art. 6 (decreto):  quinze maiores credores conhecidos serão citados pessoalmente ou nos termos do artigo 238.º-A do Código de Processo Civil, se forem pessoas colectivas. 3 - A citação dos dem -/
theorem StaleCodeRef_7513 : citesMissing a161085 "decreto" "6" a3679 { act := "Lei 41/2013", art := "238-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings