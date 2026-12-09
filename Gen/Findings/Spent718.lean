import PtLaw.Basic
import Gen.Acts.S718
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 190/2004 art. 13 (decreto): Até 11 de Dezembro de 2007 podem continuar a ser acreditados os laboratórios que prestem os serviços necessários à avaliação da conformidade dos adubos CE, no âmbito do Sistema Português da Qualidade. -/
theorem Spent_21689 : dateBefore 11 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings