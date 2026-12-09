import PtLaw.Basic
import Gen.Acts.S668
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 227-C/2000 art. 12 (decreto):   inflamação inferior a 23ºC são matérias da classe 3 [ver marg. 301, 14.º, b)]. 19.º Os isocianatos com com um ponto de inflamação superior a 61ºC: b) 2078 diisocianato  -/
theorem RepeatedWord_21506 : repeatedWord "  inflamação inferior a 23ºC são matérias da classe 3 [ver marg. 301, 14.º, b)]. 19.º Os isocianatos com com um ponto de inflamação superior a 61ºC: b) 2078 diisocianato " "com" := by decide +kernel

end PtLaw.Findings