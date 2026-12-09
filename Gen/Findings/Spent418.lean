import PtLaw.Basic
import Gen.Acts.S418
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 392/1982 art. 2 (decreto): 2 - O acto de avaliação será repetido oficiosamente, sem mais encargos para as partes, de acordo com os critérios e regras referidos no artigo anterior, logo que este entre em vigor. 3 - Ficam suspensas até 1 de Novembro -/
theorem Spent_20656 : dateBefore 1 11 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings