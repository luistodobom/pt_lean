import PtLaw.Basic
import Gen.Acts.S900
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 326/2017 art. único (decreto): Os coeficientes de desvalorização da moeda a aplicar aos bens e direitos alienados durante o ano de 2017, cujo valor deva ser atualizado nos termos dos artigos 47.º do Código do IRC e 50.º do Código do IRS, para efeitos  -/
theorem Spent_22380 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 330-B/2017 art. 1 (decreto): A presente portaria aprova um regime excecional e temporário, aplicável durante a realização do Web Summit 2017, de isenção e redução das taxas do Instituto Nacional da Propriedade Industrial, previstas na Portaria n.º 1 -/
theorem Spent_22381 : dateBefore 22 8 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings