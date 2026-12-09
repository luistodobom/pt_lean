import PtLaw.Basic
import Gen.Acts.S802
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 82/2010 art. 1 (decreto): O prazo estabelecido no Decreto-Lei n.º 137/2009, de 8 de Junho, para a apresentação do requerimento a que se refere o artigo 89.º do Decreto-Lei n.º 226-A/2007, de 31 de Maio, é prorrogado até 15 de Dezembro de 2010. -/
theorem Spent_21974 : dateBefore 15 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings