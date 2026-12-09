import PtLaw.Basic
import Gen.Acts.S448
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 257/1984 art. 1 (decreto): 1 - Os estabelecimentos fabris das Forças Armadas são autorizados a reavaliar, até 31 de Dezembro de 1984, os elementos do seu activo imobilizado corpóreo nos termos do presente diploma. 2 - A reavaliação autorizada pelo -/
theorem Spent_20757 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 257/1984 art. 5 (decreto): 1 - Os movimentos contabilísticos inerentes à reavaliação são registados a débito e a crédito de uma subconta denominada «Reserva de reavaliação - Decreto-Lei n.º ...». 2 - A reserva de reavaliação só pode ser utilizada  -/
theorem Spent_20758 : dateBefore 31 12 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings