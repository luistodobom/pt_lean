import PtLaw.Basic
import Gen.Acts.S057
import Gen.Acts.S235
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 346/1971 art. 2 (decreto):  rever, e não haverá entrega da cópia do relatório a que se refere o n.º 2.º do artigo 169.º do Regulamento de Disciplina Militar; c) O instrutor procederá à inquirição das -/
theorem StaleCodeRef_4311 : citesMissing a105807 "decreto" "2" a3920 { act := "LO 2/2009", art := "169", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 346/1971 art. 2 (decreto):  pedido de revisão, e às demais diligências a que se referem os §§ 3.º e 4.º do artigo 172.º do Regulamento de Disciplina Militar; d) Concluída a instrução pelo instrutor,  -/
theorem StaleCodeRef_4312 : citesMissing a105807 "decreto" "2" a3920 { act := "LO 2/2009", art := "172", sub := "", ctx := "" } := by decide +kernel

/-- DL 346/1971 art. 2 (decreto): esso ao relator do Conselho, seguindo-se os demais termos previstos no § 5.º do artigo 172.º do Regulamento de Disciplina Militar. Visto e aprovado em Conselho de Ministros -/
theorem StaleCodeRef_4313 : citesMissing a105807 "decreto" "2" a3920 { act := "LO 2/2009", art := "172", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings