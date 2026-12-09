import PtLaw.Basic
import Gen.Acts.S470
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 52/1985 art. 2 (decreto): Em derrogação das disposições do Acordo, Portugal poderá suspender, até 31 de Dezembro de 1985, o desarmamento pautal em relação à Comunidade, ao nível atingido em 31 de Dezembro de 1984, para os produtos constantes das  -/
theorem Spent_20822 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto do Governo 52/1985 art. 2 (decreto): Em derrogação das disposições do Acordo, Portugal poderá suspender, até 31 de Dezembro de 1985, o desarmamento pautal em relação à Comunidade, ao nível atingido em 31 de Dezembro de 1984, para os produtos constantes das  -/
theorem Spent_20823 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings