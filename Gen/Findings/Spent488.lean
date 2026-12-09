import PtLaw.Basic
import Gen.Acts.S488
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 63/1987 art. 2 (decreto): a) Isenção de sisa e de imposto sobre as sucessões e doações devidos pelas aquisições de bens imóveis destinados à sua instalação; b) Isenção de imposto de mais-valias relativamente a transmissões onerosas de terrenos pa -/
theorem Spent_20869 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 72/1987 art. 1 (decreto): 2 - É igualmente alargado, até 31 de Dezembro de 1987, o período de instalação dos estabelecimentos de ensino que atinjam no decurso de 1987 o termo do respectivo regime de instalação. -/
theorem Spent_20870 : dateBefore 31 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings