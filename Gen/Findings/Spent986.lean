import PtLaw.Basic
import Gen.Acts.S986
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 146/2026 art. 13 (decreto): 1 - Até à conclusão do processo de integração, a ESHTE mantém o regime de gestão em que se encontra à data da entrada em vigor do presente decreto-lei. 2 - O processo de integração considera-se concluído no dia da tomada -/
theorem Spent_22878 : dateBefore 9 7 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 11/2026/A art. 4 (decreto): 1 - Podem beneficiar dos apoios objeto do presente diploma os agricultores que tenham procedido à compra de sementes de milho e, ou, de sorgo, para o cultivo no ano de 2025. 2 - A condição de beneficiário prevista no núm -/
theorem Spent_22879 : dateBefore 31 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings