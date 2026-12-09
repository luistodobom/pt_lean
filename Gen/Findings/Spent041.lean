import PtLaw.Basic
import Gen.Acts.S041
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 73/2024 art. 6 (corpo): A validade do Passe Ferroviário Nacional mantém-se em vigor até ao dia 31 de outubro de 2024. -/
theorem Spent_17823 : dateBefore 31 10 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 59-A/2024 art. 26 (corpo): Podem candidatar-se à concessão dos apoios previstos no presente decreto-lei os beneficiários elegíveis, nos termos específicos de cada apoio, até 31 de março de 2025. -/
theorem Spent_17824 : dateBefore 31 3 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 113/2024 art. 1 (decreto): O presente decreto-lei: a) Procede à segunda alteração ao novo modelo de gestão integrada do património imobiliário público aprovado pelo Decreto-Lei n.º 60/2023, de 24 de julho, alterado pelo Decreto-Lei n.º 120-A/2023, -/
theorem Spent_17825 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 122/2024 art. 26 (decreto): A aquisição de bens e serviços nos domínios dos sistemas de informação destinados à ApC, I. P., pode realizar-se, durante o período de um ano a contar da data da entrada em vigor do presente decreto-lei, com recurso a pr -/
theorem Spent_17826 : dateBefore 26 2 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 99/2025 art. 23 (decreto): 1 - Os trabalhadores integrados na carreira geral de técnico superior que pertencem ao mapa de pessoal da AGSE, I. P., beneficiam, a partir de 1 de janeiro de 2026, de um sistema de incentivos por desempenho, atribuído e -/
theorem Spent_17827 : dateBefore 1 1 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 101/2025 art. 18 (decreto): A aquisição de bens e serviços nos domínios dos sistemas de informação e infraestrutura tecnológica destinados à DGEPA deve ser articulada com a AGSE, I. P., enquanto entidade responsável pela coordenação e gestão centra -/
theorem Spent_17828 : dateBefore 26 2 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 132/2025 art. 20 (decreto): O contrato-programa plurianual relativo ao primeiro período quinquenal, e a que se refere o artigo 3.º do anexo ao presente decreto-lei e que dele faz parte integrante, deve ser celebrado até um ano após 1 de janeiro de  -/
theorem Spent_17829 : dateBefore 1 1 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings