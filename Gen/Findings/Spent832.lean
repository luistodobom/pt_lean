import PtLaw.Basic
import Gen.Acts.S832
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 5/2012/M art. 6 (decreto): Para fazer face às necessidades de financiamento, incluindo as decorrentes das iniciativas de apoio e reconstrução na RAM na sequência da intempérie de 20 de fevereiro de 2010, fica o Governo Regional autorizado a aument -/
theorem Spent_22054 : dateBefore 20 2 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 5/2012/M art. 52 (decreto): As receitas depositadas nos cofres da Região até 31 de março de 2013 que digam respeito a cobranças efetuadas em 2012 poderão excecionalmente ser consideradas com referência a 31 de dezembro de 2012. -/
theorem Spent_22055 : dateBefore 31 3 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 90/2012 art. 1 (decreto): O presente decreto-lei transpõe para a ordem jurídica interna a Diretiva n.º 2009/126/CE , do Parlamento Europeu e do Conselho, de 21 de outubro de 2009, relativa à fase ii da recuperação de vapores de gasolina durante o -/
theorem Spent_22056 : dateBefore 21 10 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings