import PtLaw.Basic
import Gen.Acts.S028
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 186/2009 art. 8 (decreto): 1 - São revogados a alínea f) do n.º 1 do artigo 2.º e os n.os 13 a 21 do artigo 6.º do Código do IVA, aprovado pelo Decreto-Lei n.º 394-B/84, de 26 de Dezembro, e o n.º 2 do artigo 23.º do Regime do IVA nas Transacções  -/
theorem Spent_17670 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 70/2009 art. 5 (decreto): 1 - O presente decreto-lei aplica-se aos processos de renovação de licenças para a actividade de rádio iniciados desde o dia 1 de Setembro de 2008 até a sua entrada em vigor. 2 - Para os processos referidos no número ant -/
theorem Spent_17671 : dateBefore 1 9 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 103/2009 art. 3 (corpo): 1 - Para efeitos de acesso à linha de crédito, os mutuários devem efectuar até 31 de Dezembro de 2010 o respectivo pedido junto da instituição de crédito mutuante, sem prejuízo do disposto no n.º 3 do artigo anterior. 2  -/
theorem Spent_17672 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings