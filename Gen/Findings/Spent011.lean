import PtLaw.Basic
import Gen.Acts.S011
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 24/1991 art. 2 (decreto): 1 - É criada uma comissão que funcionará sob a presidência do Banco de Portugal para acompanhar regularmente, até 31 de Dezembro de 1992, a aplicação deste diploma e propor ao Governo, pelo Ministro das Finanças, as medi -/
theorem Spent_17574 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings