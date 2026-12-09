import PtLaw.Basic
import Gen.Acts.S154
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 21323/1965 art. 22 (decreto):  inistro do Ultramar, Joaquim Moreira da Silva Cunha. Para ser publicada no Boletim Oficial de todas as as províncias ultramarinas. - J. da Silva Cunha.  -/
theorem RepeatedWord_19242 : repeatedWord " inistro do Ultramar, Joaquim Moreira da Silva Cunha. Para ser publicada no Boletim Oficial de todas as as províncias ultramarinas. - J. da Silva Cunha. " "as" := by decide +kernel

end PtLaw.Findings