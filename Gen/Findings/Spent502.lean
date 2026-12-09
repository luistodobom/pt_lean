import PtLaw.Basic
import Gen.Acts.S502
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 111/1988 art. 6 (decreto): 1 - Os movimentos contabilísticos inerentes à reavaliação são registados a débito e a crédito de uma subconta denominada «Reserva de reavaliação - Decreto-Lei n.º 111/88». 2 - Exceptuando o caso de dissolução da empresa, -/
theorem Spent_20896 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings