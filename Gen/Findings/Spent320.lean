import PtLaw.Basic
import Gen.Acts.S320
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 872/1976 art. 2 (decreto): 2. As importâncias correspondentes ao juros das obrigações subscritas de 1 a 14 de Novembro serão entregues às instituições de crédito, também por ordens de pagamento, até 30 de Novembro de 1976. -/
theorem Spent_20318 : dateBefore 30 11 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings