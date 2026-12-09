import PtLaw.Basic
import Gen.Acts.S173
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47361/1966 art. 81 (decreto):  N.º 3) "Para pagamento das gratificações aos membros do conselho técnico da da Inspecção dos Espectáculos ...» ... 60000$00 N.º 7) "Para pa  -/
theorem RepeatedWord_19484 : repeatedWord " N.º 3) \"Para pagamento das gratificações aos membros do conselho técnico da da Inspecção dos Espectáculos ...» ... 60000$00 N.º 7) \"Para pa " "da" := by decide +kernel

/-- Decreto 47361/1966 art. 915 (decreto):  nistro - Comissão Técnica de Cooperação Económica Externa»: Artigo 11.º, n.º 1) "Pagamento de todos os os encargos ...» ... 1900000$00 Secretaria de Estado da Agricul  -/
theorem RepeatedWord_19485 : repeatedWord " nistro - Comissão Técnica de Cooperação Económica Externa»: Artigo 11.º, n.º 1) \"Pagamento de todos os os encargos ...» ... 1900000$00 Secretaria de Estado da Agricul " "os" := by decide +kernel

end PtLaw.Findings