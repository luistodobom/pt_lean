import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S053
import Gen.Acts.S166
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 46980/1966 art. 100 (decreto): de seis meses, a contar da declaração da falência, for resolvido, nos termos do artigo 1197.º do Código de Processo Civil, cumprir os contratos celebrados pelo falido, ou se -/
theorem StaleCodeRef_3944 : citesMissing a94077 "decreto" "100" a3679 { act := "Lei 41/2013", art := "1197", sub := "", ctx := "" } := by decide +kernel

/-- DL 46980/1966 art. 108 (decreto): ocultar a este os resultados exactos da sua exploração, incorrerá nas penas dos artigos 219.º e 451.º do Código Penal, e o autor terá direito de rescindir o contrato. -/
theorem StaleCodeRef_3945 : citesMissing a94077 "decreto" "108" a1040 { act := "DL 48/1995", art := "451", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings