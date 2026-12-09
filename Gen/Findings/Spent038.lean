import PtLaw.Basic
import Gen.Acts.S038
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 10-A/2020 art. 35-O (corpo): Ficam dispensados do licenciamento prévio, pelo Instituto da Mobilidade e dos Transportes, I. P., previsto no n.º 1 do artigo 6.º do Decreto-Lei n.º 38/92, de 28 de março, na sua redação atual, os veículos utilizados no  -/
theorem Spent_17788 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 10-A/2020 art. 37-A (corpo): 1 - Os artigos 26.º, 28.º-A e 28.º-B vigoram até ao dia 31 de dezembro de 2020. 2 - O artigo 20.º vigora até ao dia 30 de setembro de 2022. 3 - (Revogado.) -/
theorem Spent_17789 : dateBefore 30 9 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 27/2020 art. 4 (corpo): 1 - Excecionalmente, e em derrogação do disposto no artigo 3.º-F e no artigo 3.º-I do Decreto-Lei n.º 228/2012, de 25 de outubro, no ano de 2020, o ato eleitoral realiza-se durante o mês de outubro, com um mandato de cin -/
theorem Spent_17790 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 34/2020 art. 33 (decreto): Consideram-se conformes com o Regulamento todas as instalações por cabo, designadamente os subsistemas e componentes de segurança instalados antes de 21 de abril de 2018, até ao termo de validade da sua autorização, mas  -/
theorem Spent_17791 : dateBefore 21 4 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 35/2020 art. 1 (decreto): O presente decreto-lei procede à segunda alteração ao Decreto-Lei n.º 301/2000, de 18 de novembro, alterado pelo Decreto-Lei n.º 88/2015, de 28 de maio, e transpõe para a ordem jurídica interna a Diretiva (UE) 2017/2398  -/
theorem Spent_17792 : dateBefore 5 6 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 14-C/2020 art. 4-A (corpo): Durante o ano de 2020, além do financiamento previsto no n.º 2 do artigo 289.º da Lei n.º 2/2020, de 31 de março, o Programa de Apoio à Densificação e Reforço da Oferta de Transporte Público é financiado por verbas do Fu -/
theorem Spent_17793 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 14-C/2020 art. 6-C (corpo): Sem prejuízo dos efeitos previstos no artigo anterior, o presente decreto-lei vigora até 31 de dezembro de 2023. -/
theorem Spent_17794 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings