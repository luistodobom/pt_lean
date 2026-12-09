import PtLaw.Basic
import Gen.Acts.S979
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 7/2025 art. 65 (decreto): O presente Acordo é aberto para assinatura por todos os Estados e organizações de integração económica regional a partir de 20 de setembro de 2023 e permanecerá aberto para assinatura na sede das Nações Unidas, em Nova Y -/
theorem Spent_22854 : dateBefore 20 9 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 6/2025/M art. 1 (decreto): É fixado em € 950,00 (novecentos e cinquenta euros) para valer no ano de 2025, o valor do metro quadrado padrão para efeitos da indústria da construção civil. -/
theorem Spent_22855 : dateBefore 31 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings