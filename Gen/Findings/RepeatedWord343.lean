import PtLaw.Basic
import Gen.Acts.S343
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Resolução 5/1978/A art. 19 (decreto):  s. 2 - O Presidente, um Vice-Presidente e um Secretário são propostos pelo Partido Social-Democrata e e um Vice-Presidente e um Secretário são propostos pelo Partid  -/
theorem RepeatedWord_20391 : repeatedWord " s. 2 - O Presidente, um Vice-Presidente e um Secretário são propostos pelo Partido Social-Democrata e e um Vice-Presidente e um Secretário são propostos pelo Partid " "e" := by decide +kernel

end PtLaw.Findings