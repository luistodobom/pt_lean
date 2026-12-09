import PtLaw.Basic
import Gen.Acts.S027
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 41/2008 art. 12 (decreto): Assumem as competências de serviços processadores, durante o ano de 2008, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilística,  -/
theorem Spent_17664 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 41/2008 art. 27 (decreto): 1 - Durante o ano de 2008, os despachos a que se referem os n.os 2 do artigo 33.º do Decreto-Lei n.º 106/98, de 24 de Abril, e 2 do artigo 2.º e 2 do artigo 5.º do Decreto-Lei n.º 192/95, de 28 de Julho, são da competênc -/
theorem Spent_17665 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 41/2008 art. 41 (decreto): A assunção de encargos durante o ano de 2008, nos termos do artigo 100.º da Lei n.º 67-A/2007, de 31 de Dezembro, depende de autorização do Ministro da Defesa Nacional. -/
theorem Spent_17666 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 17/2008 art. 5 (corpo): As Comemorações do Centenário decorrem entre 31 de Janeiro de 2010 e 5 de Outubro de 2010, sem prejuízo da realização de acções pontuais até à data do centenário da primeira Constituição republicana, aprovada em 1911. -/
theorem Spent_17667 : dateBefore 5 10 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 34/2009 art. 11 (decreto): 1 - Salvaguardado o disposto no número seguinte, o regime excepcional previsto no presente decreto-lei é aplicável aos procedimentos de formação de contratos públicos cuja decisão de contratar seja tomada até 31 de Dezem -/
theorem Spent_17668 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 305/2009 art. 19 (corpo): As câmaras municipais e as juntas de freguesia promovem a revisão dos seus serviços, em cumprimento do disposto no presente decreto-lei, até 31 de Dezembro de 2010. -/
theorem Spent_17669 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings