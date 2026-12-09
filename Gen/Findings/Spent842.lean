import PtLaw.Basic
import Gen.Acts.S842
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 401/2012 art. único (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2012, cujo valor deva ser atualizado nos termos dos artigos 47.º do Código do Imposto sobre o Rendimento das Pessoas Col -/
theorem Spent_22080 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 265/2012 art. 1 (decreto): O artigo 78.º do Decreto-Lei n.º 309/2009, de 23 de outubro, alterado pelo Decreto-Lei n.º 115/2011, de 5 de dezembro, passa a ter a seguinte redação: "Artigo 78.º [...] 1 - [...]. 2 - Sem prejuízo do disposto no artigo  -/
theorem Spent_22081 : dateBefore 30 6 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 424/2012 art. 1 (decreto): É fixado em (euro) 482,40 o valor médio de construção por metro quadrado, para efeitos do artigo 39.º do Código do Imposto Municipal sobre os Imóveis, a vigorar no ano de 2013. -/
theorem Spent_22082 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings