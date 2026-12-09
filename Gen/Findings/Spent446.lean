import PtLaw.Basic
import Gen.Acts.S446
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 210-A/1984 art. 12 (decreto): Até à data do vencimento dos primeiros juros, a Junta do Crédito Público entregará, a cada uma das instituições de crédito que tenham participado na colocação, uma ordem de pagamento da importância correspondente aos jur -/
theorem Spent_20754 : dateBefore 2 1 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings