import PtLaw.Basic
import Gen.Acts.S450
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 31/1984/A art. 40 (decreto): 2 - Os delegados escolares manterão até 31 de Agosto de 1985 a remuneração atribuída pelo Decreto Regulamentar Regional n.º 45/80/A, de 26 de Setembro, sem direito a qualquer gratificação. -/
theorem Spent_20761 : dateBefore 31 8 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 73/1984 art. 80 (decreto): Os sistemas de carga de baterias de acumuladores empregues para alimentação de circuitos de comunicações internas de tensão inferior a 50 V, deverão manter a tensão nos terminais dos utilizadores dentro de valores de (ma -/
theorem Spent_20762 : dateBefore 27 7 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings