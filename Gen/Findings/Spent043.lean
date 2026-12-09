import PtLaw.Basic
import Gen.Acts.S043
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 1/2022 art. 45 (corpo): 1 - O presente decreto regulamentar aplica-se aos pedidos de reconhecimento do estatuto de cuidador informal pendentes de decisão à data da sua entrada em vigor, sem prejuízo do disposto no número seguinte. 2 - Os requer -/
theorem Spent_17835 : dateBefore 31 3 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings