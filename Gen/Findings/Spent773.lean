import PtLaw.Basic
import Gen.Acts.S773
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1305/2008 art. 2 (decreto): Ao Regulamento aprovado pela Portaria n.º 618/2008, de 14 de Julho, é aditado o n.º 2 do artigo 13.º, com a seguinte redacção: "Artigo 13.º [...] 1 - ... 2 - Pode ser aberto novo período para submissão de pedidos de apoi -/
theorem Spent_21854 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings