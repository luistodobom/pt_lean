import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S047
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 80/1977 art. 3 (decreto): e à nacionalização, qualquer dos motivos de declaração de falência previstos no artigo 1147.º do Código de Processo Civil; d) No caso de abandono injustificado, nos termos d -/
theorem StaleCodeRef_2027 : citesMissing a3305 "decreto" "3" a3679 { act := "Lei 41/2013", art := "1147", sub := "", ctx := "" } := by decide +kernel

/-- Lei 34/1987 art. 44 (corpo): o de procedimento, se julgar ser esse o caso, pelo crime previsto e punido pelo artigo 408.º do Código Penal. 2 - As penas cominadas por aquela disposição legal serão agrav -/
theorem StaleCodeRef_2064 : citesMissing a3332 "corpo" "44" a1040 { act := "DL 48/1995", art := "408", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings