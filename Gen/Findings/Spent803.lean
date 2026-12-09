import PtLaw.Basic
import Gen.Acts.S803
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 495-A/2010 art. 12 (decreto): As candidaturas apresentadas para a campanha de 2010-2011 são decididas até 30 de Novembro de 2010 e para as campanhas seguintes, o prazo de decisão será definido por despacho do Ministro da Agricultura, do Desenvolvimen -/
theorem Spent_21975 : dateBefore 30 11 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 495-A/2010 art. 12 (anexo2): As candidaturas apresentadas para a campanha de 2010-2011 são decididas até 30 de Novembro de 2010 e para as campanhas seguintes, o prazo de decisão será definido por despacho do Ministro da Agricultura, do Desenvolvimen -/
theorem Spent_21976 : dateBefore 30 11 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings