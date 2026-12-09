import PtLaw.Basic
import Gen.Acts.S698
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 30/2003 art. 14 (decreto):  to, à autoridade competente: a) O nome ou denominação social e endereço da respectiva sede bem como do do fabricante; b) A lista dos dispositivos colocados no mercado  -/
theorem RepeatedWord_21630 : repeatedWord " to, à autoridade competente: a) O nome ou denominação social e endereço da respectiva sede bem como do do fabricante; b) A lista dos dispositivos colocados no mercado " "do" := by decide +kernel

end PtLaw.Findings