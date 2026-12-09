import PtLaw.Basic
import Gen.Acts.S374
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 142-A/1979 art. 3 (decreto): Em derrogação do artigo 6.º, parágrafo 1, do Protocolo n.º 1 do Acordo, Portugal pode introduzir, aumentar ou restabelecer, até 31 de Dezembro de 1982, direitos aduaneiros ad valorem nos limites previstos no artigo 6.º d -/
theorem Spent_20512 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 142-A/1979 art. 1 (anexo): Em derrogação do Protocolo n.º 6 do Acordo, Portugal fica autorizado a manter, até 31 de Dezembro de 1984, o regime definido nos artigos seguintes e aplicável à montagem e à importação de veículos automóveis, motorizadas -/
theorem Spent_20513 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 144-A/1979 art. 21 (decreto): O presente Acordo entrará em vigor provisoriamente na data da sua assinatura e definitivamente na data da troca de notas confirmando a sua aprovação em conformidade com os requisitos constitucionais de ambos os países e  -/
theorem Spent_20514 : dateBefore 13 1 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 519-Z/1979 art. 43 (decreto): Os encargos com o pessoal emergentes da publicação deste diploma poderão ser satisfeitos, durante o ano de 1980, pelas disponibilidades das dotações orçamentais consignadas ao pagamento de remunerações certas e permanent -/
theorem Spent_20515 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings