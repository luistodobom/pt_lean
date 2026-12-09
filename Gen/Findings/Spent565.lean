import PtLaw.Basic
import Gen.Acts.S565
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 9/1993 art. 3 (decreto): Podem ser comercializados até 31 de Dezembro de 1992 os alimentos compostos para animais fabricados antes de 22 de Janeiro de 1992, desde que obedeçam às condições estabelecidas no presente diploma e nos diplomas referid -/
theorem Spent_21124 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/1993/M art. 17 (decreto): Até à publicação dos diplomas a que se refere o n.º 2 do artigo 4.º, mantém-se em vigor o Decreto Regulamentar Regional n.º 12/90/M, de 28 de Junho, assim como o Decreto Regulamentar Regional n.º 10/90/M, de 30 de Maio,  -/
theorem Spent_21125 : dateBefore 21 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings