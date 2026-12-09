import PtLaw.Basic
import Gen.Acts.S077
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 198/2023 art. 10 (corpo): Até 31 de dezembro de 2024 é permitida a utilização de redes de arrasto de vara dirigido à língua com malhagem mínima de 32 mm. -/
theorem Spent_18369 : dateBefore 31 12 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 190/2023 art. 11 (corpo): 1 - Os pedidos de pagamento são liquidados pelo IFAP, I. P., até ao último dia do exercício financeiro FEAGA de 2023. 2 - Os montantes indevidamente recebidos são reembolsados pelo beneficiário nos termos do artigo 40.º  -/
theorem Spent_18370 : dateBefore 15 4 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 54-F/2023 art. 47 (decreto): 1 - Para o ano 2023, os programas operacionais podem ser apresentados durante um período de 15 dias úteis a contar do dia seguinte à data de publicação da presente portaria, sendo a decisão notificada até 10 dias úteis a -/
theorem Spent_18371 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 10/2023 art. 6 (corpo): Os montantes a transferir por aluno através do Fundo de Financiamento da Descentralização, calculados nos termos dos artigos anteriores, podem ser alvo de atualização, a efetuar nos seguintes termos: a) A título extraord -/
theorem Spent_18372 : dateBefore 1 1 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 376/2023 art. 5 (corpo): Os beneficiários têm direito a receber a quantia de: a) 7 % do montante total do gasto em gasóleo no ano de 2021, evidenciados pelos registos contabilísticos; b) (euro)7,7 % do montante total do gasto em gasóleo no ano d -/
theorem Spent_18373 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 7-A/2023 art. 1 (corpo): É fixado em (euro) 532 o valor médio de construção por metro quadrado, para efeitos do artigo 39.º do Código do Imposto Municipal sobre Imóveis, a vigorar no ano de 2023. -/
theorem Spent_18374 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings