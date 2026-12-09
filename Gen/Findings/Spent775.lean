import PtLaw.Basic
import Gen.Acts.S775
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 247/2008 art. 1 (decreto): O prazo a que se refere o n.º 2 do artigo 6.º do Decreto-Lei n.º 270/2002, de 2 de Dezembro, com a última redacção dada pelo Decreto-Lei n.º 110/2008, de 27 de Junho, é prorrogado até 31 de Dezembro de 2009. -/
theorem Spent_21859 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1533/2008 art. 1 (decreto): O valor global apurado, no ano de 2008, de acordo com os critérios estabelecidos nos n.os 3.º e 4.º da Portaria n.º 104/2008, de 5 de Fevereiro, é actualizado em 3 %. -/
theorem Spent_21860 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1551/2008 art. 1 (decreto): O artigo 1.º da Portaria n.º 1016-A/2008, de 8 de Setembro, passa a ter a seguinte redacção: "Artigo 1.º [...] 1 - ... 2 - ... 3 - ... 4 - ... 5 - O disposto nos números anteriores não produz efeitos quanto aos preços de -/
theorem Spent_21861 : dateBefore 1 4 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 45/2008/M art. 41 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2010 que digam respeito a cobranças efectuadas em 2009 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2009. -/
theorem Spent_21862 : dateBefore 31 3 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1/2009 art. 1 (decreto): 1 - O montante do apoio financeiro a transferir para a Liga dos Bombeiros Portugueses, no ano de 2008, corresponde ao que foi atribuído no ano de 2007, actualizado em 2,5 %. 2 - O apoio financeiro a que se refere o númer -/
theorem Spent_21863 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings