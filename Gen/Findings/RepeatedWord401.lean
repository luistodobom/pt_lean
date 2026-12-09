import PtLaw.Basic
import Gen.Acts.S401
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 95/1981 art. 24 (decreto):  ada ao abrigo do disposto nos n.os 2 e 3 do artigo 21.º; h) De qualquer reserva formulada ao abrigo das das disposições do n.º 4 do artigo 22.º; i) Da anulação de qualq  -/
theorem RepeatedWord_20601 : repeatedWord " ada ao abrigo do disposto nos n.os 2 e 3 do artigo 21.º; h) De qualquer reserva formulada ao abrigo das das disposições do n.º 4 do artigo 22.º; i) Da anulação de qualq " "das" := by decide +kernel

/-- DL 233-A/1981 art. 4 (decreto):  pectivas áreas semeadas. As pressões sobre os preços mundiais de cereais tinham abrandado no início de de 1981, apesar dos níveis de stocks permanecerem baixos. Para   -/
theorem RepeatedWord_20602 : repeatedWord " pectivas áreas semeadas. As pressões sobre os preços mundiais de cereais tinham abrandado no início de de 1981, apesar dos níveis de stocks permanecerem baixos. Para  " "de" := by decide +kernel

end PtLaw.Findings