import PtLaw.Basic
import Gen.Acts.S641
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 370/1998 art. 2 (decreto): 1 - O Hospital do Barlavento Algarvio fica sujeito ao regime de instalação estabelecido pelo Decreto-Lei n.º 215/97, de 18 de Agosto, até 31 de Dezembro de 1999, competindo ao conselho de administração do Hospital Distri -/
theorem Spent_21424 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings