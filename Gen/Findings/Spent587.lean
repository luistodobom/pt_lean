import PtLaw.Basic
import Gen.Acts.S587
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DN 547/1994 art. 12 (decreto): 1 - Só deverão ser apoiados projectos cujo faseamento e calendarização terminem em 31 de Julho de 2000. 2 - O promotor ou promotor-líder para os casos previstos na alínea b) do n.º 1 e no n.º 2 do artigo 4.º deverão apre -/
theorem Spent_21211 : dateBefore 31 8 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 545/1994 art. 12 (decreto): 1 - Só deverão ser apoiados projectos cuja concretização se verifique até 30 de Setembro de 2000, sem prejuízo do que vier a ser estabelecido em regulamentação específica, na qual poderá ser fixada uma data anterior àque -/
theorem Spent_21212 : dateBefore 30 9 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 215/1994 art. único (decreto): 1 - As empresas seguradoras que não tiverem dado cumprimento ao disposto no Decreto-Lei n.º 105/94, de 23 de Abril, podem continuar a aplicar, até 1 de Outubro do corrente ano, a anterior legislação, que para o efeito é  -/
theorem Spent_21214 : dateBefore 29 7 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings