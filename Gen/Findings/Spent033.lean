import PtLaw.Basic
import Gen.Acts.S033
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 243/2015 art. 150 (decreto): Sem prejuízo do disposto no n.º 5 do artigo 59.º, nos anos de 2017 a 2019, a dispensa de trabalhar por turnos de serviço em período noturno, mediante requerimento dirigido ao diretor nacional da PSP, tem lugar nos seguin -/
theorem Spent_17712 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 243/2015 art. 155 (decreto): Até 31 de dezembro de 2024, podem ser opositores ao procedimento de promoção à categoria de chefe coordenador, os chefes que possuam 20 ou mais anos de tempo de permanência na carreira de chefe de polícia. -/
theorem Spent_17713 : dateBefore 31 12 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 243/2015 art. 156 (decreto): Até 31 de dezembro de 2019, podem ser opositores ao procedimento de promoção à categoria de agente coordenador, os agentes principais que, à data da entrada em vigor do presente decreto-lei, possuam 25 ou mais anos de te -/
theorem Spent_17714 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings