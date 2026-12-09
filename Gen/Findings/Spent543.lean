import PtLaw.Basic
import Gen.Acts.S543
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 9-A/1991 art. 60 (decreto): 1 - O presente Acordo, depositado junto do Governo da República Francesa (a seguir denominado «Depositário»), ficará aberto para assinatura de todos os membros potenciais enumerados no anexo A do presente Acordo até 31 d -/
theorem Spent_21002 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 8/1991 art. 7 (decreto): 1 - ... 2 - ... 3 - A Assembleia da República apreciará anualmente um relatório, a apresentar pelo Governo até 31 de Março, sobre a situação do País no que toca à segurança interna, bem como sobre a actividade das forças -/
theorem Spent_21003 : dateBefore 14 3 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings