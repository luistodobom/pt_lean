import PtLaw.Basic
import Gen.Acts.S751
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 206/2007 art. 4 (decreto): ado concedidas para produtos fitofarmacêuticos contendo a substância activa warfarina ou tolilfluanida são revistas até 31 de Junho de 2007, em conformidade com as disposições do Decreto-Lei n.º 94/98, de 15 de Abril, v -/
theorem BadDate_17427 : impossibleDate 31 6 2007 := by decide

end PtLaw.Findings