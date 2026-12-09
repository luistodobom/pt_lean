import PtLaw.Basic
import Gen.Acts.S258
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 202/1973 art. 616 (decreto):  Lisboa, dez o do Porto e cinco os de Coimbra e Évora; oito dos membros do conselho de Lisboa, cinco do do Porto e dois dos de Coimbra e Évora são eleitos pela assembl  -/
theorem RepeatedWord_20010 : repeatedWord " Lisboa, dez o do Porto e cinco os de Coimbra e Évora; oito dos membros do conselho de Lisboa, cinco do do Porto e dois dos de Coimbra e Évora são eleitos pela assembl " "do" := by decide +kernel

end PtLaw.Findings