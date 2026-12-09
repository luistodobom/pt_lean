import PtLaw.Basic
import Gen.Acts.S819
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 3/2011 art. 9 (decreto): 1 - A fase de provas públicas inicia-se no dia seguinte à elaboração das listas referidas no n.º 4 do artigo 7.º e deve estar concluída até ao dia 15 de Julho de 2011. 2 - Finda a fase de provas públicas, o júri elabora  -/
theorem Spent_22001 : dateBefore 15 7 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 7/2011 art. 4 (decreto): As comunicações e a fixação dos períodos de funcionamento diário e semanal da farmácia de oficina destinados a vigorar desde a entrada em vigor do presente decreto-lei até ao dia 30 de Junho de 2011 regem-se pelo dispost -/
theorem Spent_22002 : dateBefore 30 6 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 2/2011/M art. 6 (decreto): Para fazer face às necessidades de financiamento do Orçamento da Região Autónoma da Madeira para 2011, incluindo as decorrentes das iniciativas de apoio e reconstrução na Região Autónoma da Madeira na sequência da intemp -/
theorem Spent_22003 : dateBefore 20 2 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 2/2011/M art. 59 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2012 que digam respeito a cobranças efectuadas em 2011 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2011. -/
theorem Spent_22004 : dateBefore 31 3 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings