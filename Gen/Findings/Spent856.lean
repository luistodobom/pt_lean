import PtLaw.Basic
import Gen.Acts.S856
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 41/2014 art. 5 (decreto): A partir da entrada em vigor da presente portaria e até 31 de dezembro de 2014, não se aplicam a esta unidade populacional as disposições previstas na Portaria n.º 20/2013, de 22 de janeiro. -/
theorem Spent_22156 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 13/2014 art. 4 (decreto): Excecionalmente, no ano de 2014, os prazos a que se referem o n.º 2 do artigo 4.º e o n.º 2 do artigo 5.º, ambos da Lei n.º 64/2013, de 27 de agosto, são dilatados para o final do mês de março e o final do mês de feverei -/
theorem Spent_22157 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 13/2014 art. 6 (decreto): É repristinado, durante o ano de 2014, o disposto no artigo 19.º da Lei Orgânica n.º 2/2010, de 16 de junho. -/
theorem Spent_22158 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 69/2014 art. 1 (decreto): É prorrogado até 30 de junho de 2014 o prazo previsto no n.º 1 do artigo 8.º da Portaria n.º 332-A/2013, de 11 de novembro. -/
theorem Spent_22159 : dateBefore 30 6 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings