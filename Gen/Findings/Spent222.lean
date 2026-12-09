import PtLaw.Basic
import Gen.Acts.S222
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 386/1970 art. 6 (decreto): As pensões não abrangidas pelos artigos anteriores concedidas pelo Estado independentemente das remunerações ou com base nas que vigoraram até 31 de Dezembro de 1969 são aumentadas das seguintes percentagens: a) De 10 po -/
theorem Spent_19830 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 387/1970 art. 2 (decreto): (ver documento original) 2. Os encargos anuais atribuídos à Direcção-Geral dos Serviços Hidráulicos serão satisfeitos por comparticipação do Fundo de Desemprego na parte que a seguir se indica: Em 1970 ... 600000$00 Em 1 -/
theorem Spent_19831 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings