import PtLaw.Basic
import Gen.Acts.S504
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 156/1988 art. 26 (decreto): 1 - Para efeitos deste diploma são consideradas como reformas antecipadas decorrentes de desgaste físico prematuro as pensões de invalidez concedidas a trabalhadores abrangidos no âmbito da Convenção durante os anos de 1 -/
theorem Spent_20899 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 20/1988 art. 33 (decreto): Os cursos actuais mantêm-se regulados pela legislação em vigor até se extinguirem e serem substituídos pelos referidos no n.º 1 do artigo 11.º Aníbal António Cavaco Silva - Eurico Silva Teixeira de Melo - Roberto Artur d -/
theorem Spent_20900 : dateBefore 15 4 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings