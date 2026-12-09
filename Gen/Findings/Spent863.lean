import PtLaw.Basic
import Gen.Acts.S863
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 231-A/2014 art. 2 (decreto): 1 - Para efeitos do disposto no n.º 2 do artigo 6.º e do artigo 7.º do Decreto-Lei n.º 112/2011, de 29 de novembro, na redação dada pelo Decreto-Lei n.º 19/2014, de 5 de fevereiro, os países de referência são Eslovénia,  -/
theorem Spent_22184 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 231-A/2014 art. 3 (decreto): É suspensa no ano de 2015 a aplicação do artigo 6.º da Portaria n.º 4/2012, de 2 de janeiro. -/
theorem Spent_22185 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings