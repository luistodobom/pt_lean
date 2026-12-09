import PtLaw.Basic
import Gen.Acts.S858
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 98/2014 art. 2 (decreto): É alterado o artigo 2.º da Portaria n.º 41/2014, de 17 de fevereiro, que passa a ter a seguinte redação: "Artigo 2.º Gestão da quota 1 - A quota de sarda atribuída a Portugal em 2014 é repartida do seguinte modo: a) 12,5 -/
theorem Spent_22166 : dateBefore 1 7 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 110/2014 art. 1 (decreto): No ano de 2014, o período crítico no âmbito do Sistema de Defesa da Floresta Contra Incêndios, vigora de 1 de julho a 30 de setembro, e nele devem ser asseguradas medidas especiais de prevenção contra incêndios florestai -/
theorem Spent_22167 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings