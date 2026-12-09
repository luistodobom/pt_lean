import PtLaw.Basic
import Gen.Acts.S211
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 49336/1969 art. 1 (decreto): A eleição dos Procuradores à Câmara Corporativa em representação dos municípios realizar-se-á no dia 7 de Novembro próximo e nos termos estabelecidos no Decreto n.º 29112, de 12 de Novembro de 1938, devendo as formalidad -/
theorem Spent_19782 : dateBefore 12 11 1938 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49337/1969 art. 2 (decreto): Seja qual for o valor da obra a realizar, não poderão os Serviços Sociais das Forças Armadas despender com pagamentos relativos à obra executada, por virtude do contrato, mais de 1798095$60 no corrente ano económico, 300 -/
theorem Spent_19783 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49338/1969 art. 2 (decreto): Seja qual for o valor da obra a realizar, não poderão os Serviços Sociais das Forças Armadas despender com pagamentos relativos à obra executada, por virtude do contrato, mais de 853516$40 no corrente ano económico, 2000 -/
theorem Spent_19784 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings