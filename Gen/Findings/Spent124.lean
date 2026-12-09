import PtLaw.Basic
import Gen.Acts.S124
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44863/1963 art. 1 (decreto): Tendo sido adjudicada, mediante concurso, à Tipografia Severo, Freitas & Freitas (Filho), de Lisboa, a edição de certas publicações permanentes que interessam à Administração-Geral dos Correios, Telégrafos e Telefones, f -/
theorem Spent_18920 : dateBefore 1 1 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 19666/1963 art. 95 (decreto): Compete exclusivamente à Junta o fornecimento das máquinas, ferramentas, utensílios e qualquer outro material de apetrechamento portuário para uso na sua área de jurisdição, desde que haja equipamento disponível. § 1.º C -/
theorem Spent_18921 : dateBefore 29 1 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 19670/1963 art. 10 (decreto): A gestão das receitas e despesas próprias do Núcleo; A autorização de despesas até aos limites e nos termos fixados no Decreto-Lei n.º 41375, de 10 de Novembro de 1957; A apreciação do orçamento; A aprovação do processo  -/
theorem Spent_18922 : dateBefore 10 11 1957 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings