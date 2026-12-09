import PtLaw.Basic
import Gen.Acts.S852
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 315/2013 art. 2 (decreto): Os promotores a que se refere a alínea b) do artigo 2º do Regulamento do Regime de Apoio às Ações Coletivas, que, à data da entrada em vigor da presente portaria, já tenham solicitado adiantamentos, nos termos e condiçõe -/
theorem Spent_22130 : dateBefore 30 11 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings