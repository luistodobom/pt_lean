import PtLaw.Basic
import Gen.Acts.S041
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 73/2024 art. 6 (corpo): A validade do Passe Ferroviário Nacional mantém-se em vigor até ao dia 31 de outubro de 2024. -/
theorem Spent_3265 : dateBefore 31 10 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 59-A/2024 art. 26 (corpo): Podem candidatar-se à concessão dos apoios previstos no presente decreto-lei os beneficiários elegíveis, nos termos específicos de cada apoio, até 31 de março de 2025. -/
theorem Spent_3266 : dateBefore 31 3 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 99/2024 art. 290 (anexo): De acordo com o regime de transferência intertemporal estabelecido no artigo 208.º só podem ser repercutidos nos proveitos a recuperar pelas empresas reguladas os ajustamentos tarifários referentes a sobrecustos com a pr -/
theorem Spent_3267 : dateBefore 31 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 99/2024 art. 301 (anexo): 1 - O regime das servidões administrativas de linhas elétricas consta de legislação complementar, devendo o respetivo projeto ser submetido pela DGEG, após audição dos operadores da RESP, ao membro do Governo responsável -/
theorem Spent_3268 : dateBefore 19 11 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 113/2024 art. 1 (decreto): O presente decreto-lei: a) Procede à segunda alteração ao novo modelo de gestão integrada do património imobiliário público aprovado pelo Decreto-Lei n.º 60/2023, de 24 de julho, alterado pelo Decreto-Lei n.º 120-A/2023, -/
theorem Spent_3269 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 122/2024 art. 26 (decreto): A aquisição de bens e serviços nos domínios dos sistemas de informação destinados à ApC, I. P., pode realizar-se, durante o período de um ano a contar da data da entrada em vigor do presente decreto-lei, com recurso a pr -/
theorem Spent_3270 : dateBefore 26 2 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 99/2025 art. 23 (decreto): 1 - Os trabalhadores integrados na carreira geral de técnico superior que pertencem ao mapa de pessoal da AGSE, I. P., beneficiam, a partir de 1 de janeiro de 2026, de um sistema de incentivos por desempenho, atribuído e -/
theorem Spent_3271 : dateBefore 1 1 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 101/2025 art. 18 (decreto): A aquisição de bens e serviços nos domínios dos sistemas de informação e infraestrutura tecnológica destinados à DGEPA deve ser articulada com a AGSE, I. P., enquanto entidade responsável pela coordenação e gestão centra -/
theorem Spent_3272 : dateBefore 26 2 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 132/2025 art. 20 (decreto): O contrato-programa plurianual relativo ao primeiro período quinquenal, e a que se refere o artigo 3.º do anexo ao presente decreto-lei e que dele faz parte integrante, deve ser celebrado até um ano após 1 de janeiro de  -/
theorem Spent_3273 : dateBefore 1 1 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings