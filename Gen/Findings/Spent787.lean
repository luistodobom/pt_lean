import PtLaw.Basic
import Gen.Acts.S787
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 81/2009 art. 28 (decreto): O presente Tratado fica aberto a assinatura, por qualquer Estado membro da OMPI e pela Comunidade Europeia, até 31 de Dezembro de 1997. -/
theorem Spent_21923 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings