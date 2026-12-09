import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S988
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 214/2026 art. 76 (decreto):  e 51.º-B e dos artigos constantes do título iii e do título vi, com exceção do artigo 54.º, do Decreto-Lei n.º 74/2006, de 24 de março, produz efeitos quando entrarem em  -/
theorem WillBreak_17420 : citesSoonRevoked a275168 "decreto" "76" a1650 { act := "DL 74/2006", art := "54", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings