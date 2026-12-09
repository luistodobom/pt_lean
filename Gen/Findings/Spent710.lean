import PtLaw.Basic
import Gen.Acts.S710
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1423-B/2003 art. 30 (decreto): ... 2 - As embarcações registadas nas Capitanias da Figueira da Foz e de Caminha que, à data de entrada em vigor do presente diploma, utilizem redes camaroeiras do pilado com portas deverão, até 31 de Dezembro de 2005, r -/
theorem Spent_21658 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 30-A/2003/M art. 31 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2005, que digam respeito a cobranças efectuadas em 2004, poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2004. -/
theorem Spent_21659 : dateBefore 31 3 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 4/2004 art. 1 (decreto): 1 - Estão isentos de tributação emolumentar todos os actos notariais e de registo decorrentes do processo de extinção de sociedades comerciais que tenham por objecto o exercício da actividade de transportes em táxi, incl -/
theorem Spent_21660 : dateBefore 31 7 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 1/2004 art. 1 (decreto): A substituição do alvará de transporte em táxi emitido em nome de uma sociedade comercial por alvará a emitir a empresário em nome individual ou a estabelecimento individual de responsabilidade limitada bem como a respec -/
theorem Spent_21661 : dateBefore 31 7 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings