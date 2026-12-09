import PtLaw.Basic
import Gen.Acts.S865
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 280/2014 art. 1 (decreto): É fixado em (euro) 482,40 o valor médio de construção por metro quadrado, para efeitos do artigo 39.º do Código do Imposto Municipal sobre os Imóveis, a vigorar no ano de 2015. -/
theorem Spent_22188 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 281/2014 art. 1 (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2014, cujo valor deva ser atualizado nos termos dos artigos 47.º do Código do IRC e 50.º do Código do IRS, para efeitos  -/
theorem Spent_22189 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 18/2014/M art. 7 (decreto): 1 - Para fazer face às necessidades de financiamento decorrentes do Orçamento da Região Autónoma da Madeira, incluindo as decorrentes das iniciativas de apoio e reconstrução na Região Autónoma da Madeira na sequência da  -/
theorem Spent_22190 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 18/2014/M art. 69 (decreto): As receitas depositadas nos cofres da Região Autónoma da Madeira até 31 de março de 2016 que digam respeito a cobranças efetuadas em 2015 poderão excecionalmente ser consideradas com referência a 31 de dezembro de 2015. -/
theorem Spent_22191 : dateBefore 31 3 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 286-A/2014 art. 4 (decreto): 1 - Os valores mínimos das pensões de sobrevivência são garantidos por aplicação das respetivas percentagens de cálculo aos valores mínimos das pensões de invalidez e velhice fixados no n.º 1 do artigo 3.º desta portaria -/
theorem Spent_22192 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 12/2015 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2015, duas emissões comemorativas da moeda corrente -/
theorem Spent_22193 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 18/2015 art. 2 (decreto): O artigo 6.º do Decreto-Lei n.º 78/2014, de 14 de maio, passa a ter a seguinte redação: «Artigo 6.º [...] 1 - A AMT é considerada como estando em condições de prosseguir as suas atribuições a partir de 1 de fevereiro de  -/
theorem Spent_22194 : dateBefore 1 2 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings