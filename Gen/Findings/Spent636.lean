import PtLaw.Basic
import Gen.Acts.S636
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 37/1998 art. 11 (decreto): A presente Convenção estará aberta, até 31 de Dezembro de 1949, à assinatura de todos os membros da Organização das Nações Unidas e de todos os Estados que, não sendo membros, tenham sido convidados pela Assembleia Geral -/
theorem Spent_21414 : dateBefore 1 1 1950 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings