import PtLaw.Basic
import Gen.Acts.S287
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 153/1975 art. 2 (decreto):  o de sociedades a que respeita o presente diploma ficam isentos de quaisquer impostos, com excepção do do selo.  -/
theorem RepeatedWord_20186 : repeatedWord " o de sociedades a que respeita o presente diploma ficam isentos de quaisquer impostos, com excepção do do selo. " "do" := by decide +kernel

end PtLaw.Findings