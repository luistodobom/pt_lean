import PtLaw.Basic
import Gen.Acts.S560
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 145/1992 art. 5 (decreto): 2 - A realização do remanescente deverá ser efectuada em duas prestações, nos termos seguintes: a) 200000000$00 até 30 de Novembro de 1992; b) 200000000$00 até 30 de Junho de 1993. 3 - As acções são nominativas. 4 - Só p -/
theorem Spent_21103 : dateBefore 30 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 145/1992 art. 15 (decreto): 2 - A liquidação deve estar encerrada e a partilha aprovada até ao dia 31 de Dezembro de 1995. 3 - Salvo deliberação em contrário da assembleia geral, a liquidação da Sociedade será efectuada pelo conselho de administraç -/
theorem Spent_21104 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings