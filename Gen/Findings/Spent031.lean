import PtLaw.Basic
import Gen.Acts.S031
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 32/2012 art. 24 (decreto): Assumem as competências de serviços processadores, durante o ano de 2012, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilística,  -/
theorem Spent_17695 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 32/2012 art. 34 (decreto): 1 - Durante o ano de 2012, os despachos a que se referem o n.º 2 do artigo 33.º do Decreto-Lei n.º 106/98, de 24 de abril, alterado pelo Decreto-Lei n.º 137/2010, de 28 de dezembro, e pela Lei n.º 64-B/2011, de 30 de dez -/
theorem Spent_17696 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 190/2012 art. 2 (corpo): O presente decreto-lei aplica-se aos contratos de empreitada e subempreitada de obras públicas celebrados ao abrigo do Decreto-Lei n.º 59/99, de 2 de março, e aos contratos de empreitada e subempreitada de obras públicas -/
theorem Spent_17697 : dateBefore 1 7 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 190/2012 art. 4-A (corpo): O disposto nos números anteriores aplica-se, com as devidas adaptações, aos contratos de subempreitada celebrados ao abrigo do Decreto-Lei n.º 59/99, de 2 de março, e aos contratos de subempreitada de obras públicas cele -/
theorem Spent_17698 : dateBefore 1 7 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 74/2012 art. 8 (corpo): O artigo 5.º do Decreto-Lei n.º 66/2010, de 11 de junho, alterado pelo Decreto-Lei n.º 77/2011, de 20 de junho, passa a ter a seguinte redação:«Artigo 5.ºDisposição transitória1 - Os comercializadores de último recurs -/
theorem Spent_17699 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 85/2012 art. 4 (decreto): 1 - Os protocolos celebrados ao abrigo do Decreto-Lei n.º 161/2002, de 10 de julho, mantêm-se em vigor, até à celebração de novos protocolos, a qual deve ocorrer até 31 de outubro de 2013. 2 - A celebração dos protocolos -/
theorem Spent_17700 : dateBefore 31 10 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 256/2012 art. 4 (corpo): O artigo 6.º do Decreto-Lei n.º 104/2010, de 29 de setembro, alterado pelo Decreto-Lei n.º 75/2012, de 26 de março, passa a ter a seguinte redação: «Artigo 6.º [...] 1 - Os comercializadores de último recurso devem, até  -/
theorem Spent_17701 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings