import PtLaw.Basic
import Gen.Acts.S465
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 13/1985/A art. 60 (decreto): Os relatórios anuais dos médicos do trabalho nas empresas, referidos no artigo 28.º do Decreto n.º 47512, de 25 de Janeiro de 1967, devem ser enviados aos serviços da IRT até ao fim do 1.º trimestre do ano seguinte àquel -/
theorem Spent_20805 : dateBefore 25 1 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 42/1985 art. 9 (decreto): 1 - O levantamento de autos de notícia por infracções ao disposto no Código durante o ano de 1986 depende de prévia autorização do director-geral das Contribuições e Impostos, que a concederá quando tenha havido culpa gr -/
theorem Spent_20806 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 43/1985 art. 3 (decreto): O disposto nos artigos 9.º e 15.º da Lei n.º 11/82, de 2 de Junho, não se aplica à criação de novas freguesias e à elevação de povoações a vilas e de vilas a cidades que tenham ocorrido durante a actual legislatura. Apro -/
theorem Spent_20807 : dateBefore 5 8 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 18/1985/M art. 13 (decreto): a) Até 7 de Maio de 1976, todo o tempo de serviço docente prestado no ensino oficial ou equivalente; b) Após 7 de Maio de 1976, inclusive, só será contado o tempo de serviço prestado após a data de aprovação na avaliação -/
theorem Spent_20808 : dateBefore 7 5 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 18/1985/M art. 18 (decreto): 1 - Regressam ao seu lugar de origem, até 15 de Setembro de 1986, todos os orientadores e delegados de grupo à profissionalização em exercício, cessando as correspondentes funções a partir daquela data. 2 - Os docentes a -/
theorem Spent_20809 : dateBefore 30 9 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 361/1985 art. 1 (decreto): 1 - As dívidas da CP - Caminhos de Ferro Portugueses, E. P., adiante designada por CP, às instituições de crédito e ao Fundo Especial de Transportes Terrestres (FETT), contraídas até 31 de Dezembro de 1984, acrescidas do -/
theorem Spent_20810 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 361/1985 art. 5 (decreto): Os juros vencidos em 1985 até à emissão dos respectivos empréstimos obrigacionistas, correspondentes às dívidas da CP a que se referem os artigos anteriores, serão consolidados e pagos pela empresa em três prestações anu -/
theorem Spent_20811 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 361/1985 art. 7 (decreto): 1 - A CP assume os encargos até 31 de Dezembro de 1984 com reformas de letras, seus aceites, já debitados pelas instituições de crédito em contas dos sacadores, com exclusão das empresas públicas. 2 - A CP efectuará até  -/
theorem Spent_20812 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings