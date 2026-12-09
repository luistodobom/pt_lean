import PtLaw.Basic
import Gen.Acts.S040
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 87-A/2022 art. 2 (corpo): 1 - A atualização das tarifas e taxas de portagem para o ano de 2023 é fixada em 4,9 %, por aplicação de um coeficiente de 1,049 às tarifas e taxas em vigor no ano de 2022, sem prejuízo dos arredondamentos previstos cont -/
theorem Spent_3251 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50-A/2022 art. 7 (corpo): O regime previsto no presente decreto-lei vigora até 10 de janeiro de 2024. -/
theorem Spent_3252 : dateBefore 10 1 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 84-D/2022 art. 9 (corpo): 1 - Durante o primeiro trimestre do ano de 2023, o regime de apuramento e transferência dos descontos apurados será realizado de forma transitória unicamente com base nas informações prestadas por cada comercializador. 2 -/
theorem Spent_3253 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 80-A/2022 art. 7 (corpo): Até 31 de dezembro de 2025 não é devida, nos contratos de crédito abrangidos pelo presente decreto-lei, a comissão de reembolso antecipado prevista na alínea a) do n.º 5 do artigo 23.º do Decreto-Lei n.º 74-A/2017, de 23 -/
theorem Spent_3254 : dateBefore 31 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 10/2023 art. 146 (decreto): O artigo 10.º do Decreto-Lei n.º 89/2010, de 21 de julho, na sua redação atual, passa a ter a seguinte redação: «Artigo 10.º [...] O regime previsto no presente decreto-lei, com exceção do estabelecido no artigo 8.º, vig -/
theorem Spent_3255 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 10/2023 art. 154 (decreto): O artigo 18.º do Decreto-Lei n.º 28/2022, de 24 de março, passa a ter a seguinte redação: «Artigo 18.º [...] 1 - O presente decreto-lei entra em vigor no dia seguinte ao da sua publicação e vigora até 30 de junho de 2023 -/
theorem Spent_3256 : dateBefore 30 6 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 20-B/2023 art. 3 (corpo): 1 - Os apoios extraordinários criados pelo presente decreto-lei aplicam-se a obrigações emergentes de contratos celebrados até 15 de março de 2023. 2 - O disposto no número anterior aplica-se, excecional e temporariament -/
theorem Spent_3257 : dateBefore 15 3 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 54/2023 art. 6 (corpo): O artigo 9.º do Decreto-Lei n.º 111-B/2017, de 31 de agosto, na sua redação atual, passa a ter a seguinte redação: «Artigo 9.º [...] 1 - [...] 2 - [...] 3 - [...] 4 - O prazo referido no número anterior é alargado até 31 -/
theorem Spent_3258 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 60/2023 art. 22 (decreto): No ano de 2023, a remuneração da ESTAMO, S. A. prevista na alínea a) do n.º 1. do artigo 10.º é fixada em (euro) 5 000 000, ao qual acresce o IVA à taxa legal aplicável. -/
theorem Spent_3259 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 90/2023 art. 11 (decreto): A gratuidade prevista no artigo 14.º da Lei n.º 65/2019, de 23 de agosto, na redação original, mantém-se durante o período compreendido entre 25 de agosto de 2023 e a data de entrada em vigor do presente decreto-lei. -/
theorem Spent_3260 : dateBefore 25 8 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 90/2023 art. 17 (anexo3): 1 - O Governo publica um relatório anual sobre a aplicação do regime previsto na presente lei, o qual contém, nomeadamente, informação relativa à área conhecida. 2 - Sem prejuízo do disposto no número anterior, até 31 de -/
theorem Spent_3261 : dateBefore 31 7 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 103/2023 art. 19 (decreto): O artigo 7.º do Decreto-Lei n.º 50-A/2022, de 25 de julho, na sua redação atual, passa a ter a seguinte redação: «Artigo 7.º [...] O regime previsto no presente decreto-lei vigora até 10 de janeiro de 2024.» -/
theorem Spent_3262 : dateBefore 10 1 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 79/2023 art. 16 (decreto): 1 - Até à prolação do despacho a que se refere o artigo 5.º dos Estatutos, o capital estatutário, a realizar integralmente pelo Estado em numerário, é de um milhão de euros. 2 - O período de transição até 31 de dezembro  -/
theorem Spent_3263 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 17/2024 art. 92 (decreto): 1 - Até 31 de março de 2024, o FEFSS mantém o valor nominal de dívida pública portuguesa constante na sua carteira a 31 de dezembro de 2023. 2 - O IGCP, E. P. E., aplica a estes instrumentos de dívida pública ou depósito -/
theorem Spent_3264 : dateBefore 31 3 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings