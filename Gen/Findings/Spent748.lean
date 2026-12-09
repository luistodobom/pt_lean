import PtLaw.Basic
import Gen.Acts.S748
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 134/2007 art. 17 (decreto): 1 - Os gabinetes de apoio Técnico (GAT) são extintos até 30 de Junho de 2008, podendo os respectivos meios ser integrados na CCDR da correspondente área geográfica de actuação ou noutras formas de organização local, incl -/
theorem Spent_21790 : dateBefore 30 6 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings