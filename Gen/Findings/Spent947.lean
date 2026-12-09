import PtLaw.Basic
import Gen.Acts.S947
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 3/2022 art. 13 (decreto): Os produtos que à data da entrada em vigor do presente decreto-lei se encontrem colocados no mercado e não obedeçam às definições e condições de utilização previstas nos artigos 2.º e 3.º, respetivamente, podem continuar -/
theorem Spent_22650 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 7/2022 art. 2 (decreto): O artigo 3.º do Decreto-Lei n.º 240/2015, de 14 de outubro, na sua redação atual, passa a ter a seguinte redação: «Artigo 3.º [...] 1 - [...] 2 - Para efeitos do disposto no número anterior, a gestão dos estabelecimentos -/
theorem Spent_22651 : dateBefore 30 9 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 9/2022 art. 9 (decreto): 1 - Aos juros de mora das dívidas tributárias é aplicável, com as necessárias adaptações, o disposto nos artigos 190.º e 191.º do Código dos Regimes Contributivos do Sistema Previdencial de Segurança Social, aprovado em  -/
theorem Spent_22652 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 9/2022 art. 21 (decreto): 1 - O presente decreto-lei não se aplica aos contratos de serviços portuários que tenham sido celebrados antes de 15 de fevereiro de 2017 e que tenham duração limitada. 2 - Os contratos de serviços portuários celebrados  -/
theorem Spent_22653 : dateBefore 1 7 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings