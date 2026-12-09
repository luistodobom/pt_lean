import PtLaw.Basic
import Gen.Acts.S904
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 62/2018 art. 10 (decreto): No prazo máximo de 10 dias após a entrada em vigor da presente Portaria deve a DGEG publicar o Aviso a que se refere o artigo 3.º, para os pedidos de licença de produção ou aceitação de comunicação prévia para a produção -/
theorem Spent_22395 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 69/2018 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2018, duas emissões comemorativas da moeda corrente -/
theorem Spent_22396 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 19-A/2018 art. 2 (decreto): No ano de 2018, os autos de contraordenação levantados nos termos conjugados do artigo 15.º e da alínea a) do n.º 2 do artigo 38.º do Decreto-Lei n.º 124/2006, de 28 de junho, na sua redação atual, ficam sem efeito se, a -/
theorem Spent_22397 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 78/2018 art. 2 (decreto): O artigo 6.º da Portaria n.º 46/2015, de 23 de fevereiro, alterada pela Portaria n.º 117/2017, de 21 de março, passa a ter a seguinte redação: «Artigo 6.º [...] 1 - O disposto no presente capítulo é aplicável até ao dia  -/
theorem Spent_22398 : dateBefore 16 3 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 6/2018/M art. 1 (decreto): É fixado em (euro) 724,38, para valer no ano de 2018, o valor do metro quadrado padrão para efeitos da indústria da construção civil. -/
theorem Spent_22399 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 22/2018 art. 9 (decreto): 1 - No ano de 2018, para cumprimento da obrigação de gestão de combustível prevista no n.º 3 do artigo 153.º da Lei n.º 114/2017, de 29 de dezembro, os municípios podem recorrer ao ajuste direto previsto na alínea c) do  -/
theorem Spent_22400 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings