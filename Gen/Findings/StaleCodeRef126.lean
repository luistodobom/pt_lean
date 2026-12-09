import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S126
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 45005/1963 art. 167 (decreto): foi declarada, a fim de serem liquidados os juros de mora devidos nos termos do artigo 1196.º do Código de Processo Civil; c) As execuções fiscais avocadas serão devolvidas  -/
theorem StaleCodeRef_3854 : citesMissing a87722 "decreto" "167" a3679 { act := "Lei 41/2013", art := "1196", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings