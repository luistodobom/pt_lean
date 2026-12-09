import PtLaw.Basic
import Gen.Acts.S410
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 115-C/1982 art. 12 (decreto): Até à data de vencimento dos primeiros juros, a Junta do Crédito Público entregará a cada uma das instituições de crédito que tenham participado na colocação uma ordem de pagamento da importância correspondente aos juros -/
theorem Spent_20641 : dateBefore 1 2 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 137/1982 art. 27 (decreto): 2 - À gestão referida no número precedente aplicar-se-ão, sempre que possível, as leis e regulamentos gerais da contabilidade pública. 3 - A comissão instaladora prestará contas: a) Ao secretário regional competente, atr -/
theorem Spent_20643 : dateBefore 13 4 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings