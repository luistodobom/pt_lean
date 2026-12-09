import PtLaw.Basic
import Gen.Acts.S156
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 21462/1965 art. 150 (decreto):  inistro do Ultramar, Joaquim Moreira da Silva Cunha. Para ser publicada no Boletim Oficial de todas as as províncias ultramarinas. - J. da Silva Cunha.  -/
theorem RepeatedWord_19258 : repeatedWord " inistro do Ultramar, Joaquim Moreira da Silva Cunha. Para ser publicada no Boletim Oficial de todas as as províncias ultramarinas. - J. da Silva Cunha. " "as" := by decide +kernel

end PtLaw.Findings