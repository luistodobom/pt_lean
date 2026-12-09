import PtLaw.Basic
import Gen.Acts.S402
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 110/1981 art. 1 (decreto): Sem prejuízo das disposições contidas no artigo 2.º deste Protocolo, a Convenção continuará em vigor entre as Partes Presentes neste Protocolo até 30 de Junho de 1983. No entanto, se um novo acordo internacional no âmbit -/
theorem Spent_20604 : dateBefore 30 6 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 110/1981 art. 6 (decreto): Este Protocolo será submetido à ratificação, aceitação ou aprovação de todos os Governos signatários de acordo com as respectivas leis constitucionais. Os instrumentos de ratificação, aceitação ou aprovação serão deposit -/
theorem Spent_20605 : dateBefore 30 6 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings