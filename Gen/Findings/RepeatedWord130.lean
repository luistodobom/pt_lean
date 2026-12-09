import PtLaw.Basic
import Gen.Acts.S130
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45183/1963 art. único (decreto):   Oliveira Salazar - António Augusto Peixoto Correia. Para ser publicado no Boletim Oficial de todas as as províncias ultramarinas. - Peixoto Correia.  -/
theorem RepeatedWord_18985 : repeatedWord "  Oliveira Salazar - António Augusto Peixoto Correia. Para ser publicado no Boletim Oficial de todas as as províncias ultramarinas. - Peixoto Correia. " "as" := by decide +kernel

/-- Decreto 45205/1963 art. 45 (decreto):  quência for utilizada por várias redes dependentes de uma mesma administração, designa-se cada rede por por uma letra distinta colocada a seguir ao símbolo ZN, por exem  -/
theorem RepeatedWord_18994 : repeatedWord " quência for utilizada por várias redes dependentes de uma mesma administração, designa-se cada rede por por uma letra distinta colocada a seguir ao símbolo ZN, por exem " "por" := by decide +kernel

end PtLaw.Findings