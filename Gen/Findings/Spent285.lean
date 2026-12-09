import PtLaw.Basic
import Gen.Acts.S285
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 2/1975 art. único (decreto): 4. As eleições para Deputados à Assembleia Nacional Constituinte realizar-se-ão até 25 de Abril de 1975, em data a fixar pelo Presidente da República. Visto e aprovado pelo Conselho de Estado. Promulgada em 31 de Janeiro -/
theorem Spent_20174 : dateBefore 25 4 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 38-B/1975 art. 37 (decreto): 1 - Até 11 de Fevereiro de 1975 poderá qualquer eleitor reclamar, perante a comissão de recenseamento, das omissões ou inscrições indevidas no caderno de recenseamento da sua freguesia. O mesmo direito têm os partidos po -/
theorem Spent_20175 : dateBefore 12 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 38-B/1975 art. 38 (decreto): 1 - Das decisões da comissão poderão recorrer para o juiz de direito da comarca respectiva, até 13 de Fevereiro de 1975, o reclamante ou outro interessado, oferecendo com o requerimento todos os elementos necessários par -/
theorem Spent_20176 : dateBefore 13 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 56/1975 art. 2 (decreto): a) Simultaneamente com a aprovação dos planos ou esquemas de trabalho referidos; b) Posteriormente, em qualquer fase do processo expropriatório até ao pedido de indicação de árbitros a que se referem as alíneas a) e b) d -/
theorem Spent_20177 : dateBefore 14 5 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 88/1975 art. 7 (decreto): ... 5.º O prazo de doze meses previsto nos n.os 1 e 2 deste artigo pode, excepcionalmente, ser prorrogado, mês a mês, por mais seis meses, precedendo despacho ministerial de autorização, se, mediante parecer da junta méd -/
theorem Spent_20178 : dateBefore 19 2 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings