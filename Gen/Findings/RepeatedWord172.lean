import PtLaw.Basic
import Gen.Acts.S172
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 22262/1966 art. 7 (decreto):  Artigo 7.º, n.º 2) "Despesas de higiene, saúde e conforto - Luz, aquecimento, água, lavagem e e limpeza» ... 10000$00  -/
theorem RepeatedWord_19466 : repeatedWord " Artigo 7.º, n.º 2) \"Despesas de higiene, saúde e conforto - Luz, aquecimento, água, lavagem e e limpeza» ... 10000$00 " "e" := by decide +kernel

end PtLaw.Findings