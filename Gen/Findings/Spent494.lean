import PtLaw.Basic
import Gen.Acts.S494
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 268/1987 art. 7 (decreto): 1 - O empréstimo vence juros semestralmente, em 30 de Junho e 31 de Dezembro de cada ano, à taxa básica de desconto do Banco de Portugal em vigor no primeiro dia de cada período de contagem de juros, acrescida de dois po -/
theorem Spent_20882 : dateBefore 31 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings