import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S053
import Gen.Acts.S368
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 46/1979 art. 23 (decreto): dever de sigilo estabelecido no número anterior é punida com a pena prevista no artigo 462.º do Código Penal, sem prejuízo das sanções aplicáveis em processo disciplinar. -/
theorem StaleCodeRef_5516 : citesMissing a132556 "decreto" "23" a1040 { act := "DL 48/1995", art := "462", sub := "", ctx := "" } := by decide +kernel

/-- Lei 61/1979 art. 3 (decreto): ravidade da infracção, poderão ser fixados ao infractor os efeitos previstos no artigo 1191.º do Código de Processo Civil, até ao máximo de seis anos, efeitos que serão semp -/
theorem StaleCodeRef_5517 : citesMissing a132657 "decreto" "3" a3679 { act := "Lei 41/2013", art := "1191", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings