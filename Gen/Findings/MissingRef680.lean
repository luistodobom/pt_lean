import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S680
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 80/2001 art. 56 (anexo2):  os que facultem conscientemente o respectivo local à pena prevista no n.º 2 do artigo 400.º do Código Penal e determina o encerramento do escritório pela autoridade polici -/
theorem MissingRef_12876 : citesMissing a218073 "anexo2" "56" a1040 { act := "DL 48/1995", art := "400", sub := "n2", ctx := "" } := by decide +kernel

/-- Lei 80/2001 art. 56 (anexo2):  Ordem dos Advogados. 5 - Para efeito da aplicação da pena cominada no n.º 2 do artigo 400.º do Código Penal, o procedimento criminal é instaurado pelo Ministério Público,  -/
theorem MissingRef_12877 : citesMissing a218073 "anexo2" "56" a1040 { act := "DL 48/1995", art := "400", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings