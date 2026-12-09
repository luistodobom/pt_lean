import PtLaw.Basic
import Gen.Acts.S379
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 119/1980 art. 4 (decreto): Caso no quadro orgânico da PSP não haja vagas para guarda ou as existentes para subchefe não absorvam a totalidade dos agentes, os excedentes continuarão a prestar serviço na corporação na qualidade de supranumerários, a -/
theorem Spent_20525 : dateBefore 5 5 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 13/1980 art. 3 (decreto): a) Um ano para os elevadores estabelecidos até 31 de Dezembro de 1955; b) Dois anos para os elevadores estabelecidos até 31 de Dezembro de 1961; c) Três anos para os elevadores estabelecidos até 31 de Dezembro de 1966; d -/
theorem Spent_20526 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings