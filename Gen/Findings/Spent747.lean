import PtLaw.Basic
import Gen.Acts.S747
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 40/2007 art. 2 (decreto): A suspensão mencionada no artigo anterior vigora até à entrada em vigor da revisão do Plano Director Municipal de Loulé, determinada pela deliberação da Câmara Municipal de Loulé de 31 de Agosto de 2005, publicada, atrav -/
theorem Spent_21789 : dateBefore 7 10 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings