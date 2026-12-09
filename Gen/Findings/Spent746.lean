import PtLaw.Basic
import Gen.Acts.S746
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 349/2007 art. 21 (decreto): 1 - O número máximo de unidades orgânicas flexíveis da DGAIEC é fixado em 20. 2 - O número de unidades orgânicas flexíveis fixado no número anterior é reduzido para 17, até 31 de Dezembro de 2007. -/
theorem Spent_21788 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings