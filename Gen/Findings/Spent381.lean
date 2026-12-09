import PtLaw.Basic
import Gen.Acts.S381
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 181/1980 art. 6 (decreto): O pessoal actualmente ao serviço do Centro de Apoio Social de Lisboa, independentemente da existência de vínculo e da forma de recrutamento, manterá a actual situação até ser colocado nos lugares do mapa aprovado por des -/
theorem Spent_20533 : dateBefore 22 2 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings