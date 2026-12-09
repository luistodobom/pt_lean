import PtLaw.Basic
import Gen.Acts.S795
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 126/2010 art. 23 (decreto): 1 - O período de apresentação de candidaturas ao Programa é fixado nos respectivos regulamentos específicos e divulgado pelo IEFP, I. P., no seu site. 2 - O Programa é válido até 31 de Dezembro de 2010, sem prejuízo de a -/
theorem Spent_21948 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 14/2010 art. 1 (decreto): O artigo 3.º do Decreto-Lei n.º 103/2009, de 12 de Maio, passa a ter a seguinte redacção: "Artigo 3.º [...] 1 - Para efeitos de acesso à linha de crédito, os mutuários devem efectuar até 31 de Dezembro de 2010 o respecti -/
theorem Spent_21949 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 15/2010 art. 2 (decreto): O artigo 2.º do Decreto-Lei n.º 68/2009, de 20 de Março, passa a ter a seguinte redacção. "Artigo 2.º [...] 1 - É prorrogada, por um período de seis meses, a atribuição do subsídio social de desemprego inicial ou subsequ -/
theorem Spent_21950 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 154-A/2010 art. 1 (decreto): É aditado o artigo 13.º-A à Portaria n.º 300-A/2007, de 19 de Março, com a seguinte redacção: "Artigo 13.º-A Fixação de preços em 2010 No ano de 2010 os prazos fixados no n.º 1 do artigo 5.º e no n.º 6 do artigo 9.º não  -/
theorem Spent_21951 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings