import PtLaw.Basic
import Gen.Acts.S276
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 574/1974 art. 2 (decreto):  s-adjuntos, pelo delegado do procurador da República mais antigo da comarca da capital da província e e pelos chefes dos serviços provinciais de Administração Civil  -/
theorem RepeatedWord_20110 : repeatedWord " s-adjuntos, pelo delegado do procurador da República mais antigo da comarca da capital da província e e pelos chefes dos serviços provinciais de Administração Civil " "e" := by decide +kernel

end PtLaw.Findings