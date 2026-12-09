import PtLaw.Basic
import Gen.Acts.S468
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 12/1985/A art. 21 (decreto): Se a realização de eleições para os órgãos de Governo próprio da Região não permitir o cumprimento dos prazos legalmente estabelecidos, a proposta do Plano Regional deverá ser apresentada à Assembleia Regional até ao 60. -/
theorem Spent_20821 : dateBefore 2 10 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings