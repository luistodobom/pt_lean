import PtLaw.Basic
import Gen.Acts.S326
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43/1977 art. 1 (decreto): Sob reserva das disposições do artigo 2.º do presente Protocolo, a Convenção permanecerá em vigor entre as Partes no presente Protocolo até 30 de Junho de 1978, ficando, todavia, entendido que, se um novo acordo internac -/
theorem Spent_20341 : dateBefore 30 6 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 43/1977 art. 6 (decreto): O presente Protocolo ficará sujeito a ratificação, aceitação, aprovação ou conclusão pelos Governos signatários de acordo com os seus processos constitucionais ou institucionais. Os instrumentos de ratificação, aceitação -/
theorem Spent_20342 : dateBefore 18 6 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings