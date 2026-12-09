import PtLaw.Basic
import Gen.Acts.S562
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 195-A/1992 art. 10 (decreto): 1 - O prazo para a liquidação da empresa pública que gere o TNSC termina em 31 de Dezembro de 1992. 2 - Por despacho conjunto do membro do Governo responsável pela área da cultura e do Ministro das Finanças, o prazo refe -/
theorem Spent_21107 : dateBefore 31 5 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 218/1992 art. 2 (decreto): É o Ministro das Finanças igualmente autorizado a dar o seu acordo ao ajustamento das reservas por Portugal no Fundo de Desenvolvimento Social do Conselho da Europa, no montante de 0,996 milhões de ecus, a realizar até 1 -/
theorem Spent_21108 : dateBefore 1 1 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings