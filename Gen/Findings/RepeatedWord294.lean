import PtLaw.Basic
import Gen.Acts.S294
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 423/1975 art. 6 (decreto):   Membros, de acordo com o artigo 15.º, parágrafos 1 e 2, pode ser extensiva a aplicações diferentes da da previsão do tempo; m) Decide, no caso previsto no artigo 5.º  -/
theorem RepeatedWord_20213 : repeatedWord "  Membros, de acordo com o artigo 15.º, parágrafos 1 e 2, pode ser extensiva a aplicações diferentes da da previsão do tempo; m) Decide, no caso previsto no artigo 5.º " "da" := by decide +kernel

end PtLaw.Findings