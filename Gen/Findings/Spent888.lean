import PtLaw.Basic
import Gen.Acts.S888
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 290-B/2016 art. 2 (decreto): 1 - Para efeitos do disposto nos n.os 1 e 5 do artigo 10.º do Decreto-Lei n.º 97/2015, de 1 de junho, os países de referência são Espanha, França e a Itália. 2 - Os países referidos no número anterior são considerados, t -/
theorem Spent_22287 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 233/2016 art. 11 (decreto): 1 - A Convenção manter-se-á aberta para assinatura na sede da Organização a partir de 1 de janeiro de 1996 até 30 de setembro de 1996 e continuará depois disso aberta para adesão. Os Estados poderão tornar-se Partes à Co -/
theorem Spent_22288 : dateBefore 30 9 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 316/2016 art. único (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2016, cujo valor deva ser atualizado nos termos dos artigos 47.º do Código do IRC e 50.º do Código do IRS, para efeitos  -/
theorem Spent_22289 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings