import PtLaw.Basic
import Gen.Acts.S510
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 371/1988 art. 10 (decreto): 1 - As mercadorias declaradas para consumo ficam sujeitas ao pagamento de um emolumento de despacho geral de 0,9% ad valorem até 31 de Dezembro de 1988, de 0,6% entre esta data e 31 de Dezembro de 1989 e de 0,3% entre a  -/
theorem Spent_20911 : dateBefore 1 1 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings