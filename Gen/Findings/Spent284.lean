import PtLaw.Basic
import Gen.Acts.S284
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 829/1974 art. 2 (decreto): Em 1974 - até 1265000$00. Em 1975 - 1618850$00. A importância fixada para o último ano será acrescida do saldo apurado no ano que lhe antecede. Vasco dos Santos Gonçalves - José da Silva Lopes - José Augusto Fernandes. P -/
theorem Spent_20167 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 3/1975 art. 37 (decreto): 1 - Até 3 de Fevereiro de 1975 poderá qualquer eleitor reclamar, perante a comissão de recenseamento, das omissões ou inscrições indevidas no caderno de recenseamento da sua freguesia. O mesmo direito têm os partidos pol -/
theorem Spent_20168 : dateBefore 8 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 3/1975 art. 38 (decreto): 1 - Das decisões da comissão poderão recorrer para o juiz de direito da comarca respectiva, até 10 de Fevereiro de 1975, o reclamante ou outro interessado, oferecendo com o requerimento todos os elementos necessários par -/
theorem Spent_20169 : dateBefore 15 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 3/1975 art. 39 (decreto): 1 - Até 17 de Fevereiro de 1975 as comissões de recenseamento eliminarão do caderno definitivo as inscrições que tenham sido consideradas indevidas e organizarão, por ordem alfabética, um caderno suplementar com as inscr -/
theorem Spent_20170 : dateBefore 17 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 3/1975 art. 40 (decreto): 1 - A comissão de recenseamento de cada freguesia comunicará por intermédio do chefe de secretaria da câmara municipal ou, em Lisboa e Porto, do administrador do bairro, ao governador civil do respectivo distrito o númer -/
theorem Spent_20171 : dateBefore 3 3 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 3/1975 art. 2 (decreto): ARTIGO 2.º (Número de distribuição dos Deputados) 1 - ... 2 - Até 26 de Fevereiro de 1975, o Governo publicará, por decreto, o mapa com o número dos Deputados e sua distribuição pelos círculos. ... -/
theorem Spent_20172 : dateBefore 26 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 3/1975 art. 23 (decreto): 1 - ... 2 - A apresentação faz-se, até 3 de Março de 1975, perante o corregedor-presidente do círculo judicial com sede na capital do distrito e, nos círculos eleitorais de Lisboa e Porto, perante o corregedor-presidente -/
theorem Spent_20173 : dateBefore 3 3 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings