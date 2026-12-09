import PtLaw.Basic
import Gen.Acts.S262
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 439/1973 art. 32 (decreto):  . A promoção por distinção pode, em casos especiais, realizar-se a posto superior ao posto imediato do do oficial a promover.  -/
theorem RepeatedWord_20038 : repeatedWord " . A promoção por distinção pode, em casos especiais, realizar-se a posto superior ao posto imediato do do oficial a promover. " "do" := by decide +kernel

/-- Decreto 457/1973 art. 8 (decreto):  igos 7.º, 17.º e 24.º do Decreto n.º 488/72, de 5 de Dezembro, consignadas à Junta de Investigações do do Ultramar, são elevadas, respectivamente, para 13358694$00, 9  -/
theorem RepeatedWord_20039 : repeatedWord " igos 7.º, 17.º e 24.º do Decreto n.º 488/72, de 5 de Dezembro, consignadas à Junta de Investigações do do Ultramar, são elevadas, respectivamente, para 13358694$00, 9 " "do" := by decide +kernel

end PtLaw.Findings