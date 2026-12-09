import PtLaw.Basic
import Gen.Acts.S353
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 359/1978 art. 3 (decreto): Aos proprietários dos terrenos que constituem a zona de protecção fica interdito fazer quaisquer obras, construção ou plantação de espécies arbóreas ou arbustivas com carácter de permanência até à aprovação do respectivo -/
theorem Spent_20431 : dateBefore 31 10 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings