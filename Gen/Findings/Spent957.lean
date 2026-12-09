import PtLaw.Basic
import Gen.Acts.S957
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 46/2023 art. 2 (decreto): 1 - As capturas de sável ocorridas no ano de 2023, a título puramente acidental, no período de interdição da pesca dirigida a esta espécie, fixada na Portaria n.º 296/2022, de 15 de dezembro, no decurso das pescarias dir -/
theorem Spent_22735 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 6/2023/A art. 13 (decreto): 1 - Os valores previstos nos artigos 8.º e 9.º são reduzidos em 25 % durante os anos letivos de 2022-2023 e 2023-2024. 2 - Os encargos decorrentes da aplicação do número anterior têm por limite a dotação prevista no Orça -/
theorem Spent_22736 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings