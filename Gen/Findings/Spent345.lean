import PtLaw.Basic
import Gen.Acts.S345
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto lei 103-A/1978 art. 6 (decreto): 3 - A administração dos referidos bens até à verificação de um dos factos previstos no n.º 4 ou no n.º 5 deste artigo compete aos administradores residentes em Portugal ou, no caso de não os haver ou de eles não proceder -/
theorem Spent_20404 : dateBefore 15 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 111/1978 art. 55 (decreto): As prestações devidas pela exploração de prédios expropriados ou nacionalizados durante o ano de 1977-1978 serão pagas nos termos que vierem a ser regulamentados por portaria do Ministro da Agricultura e Pescas. -/
theorem Spent_20405 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 120/1978 art. 1 (decreto): Os contratos de viabilização previstos no Decreto-Lei n.º 124/77, de 1 de Abril, só poderão ser celebrados pelas empresas que, até 31 de Dezembro de 1978, enviem à Comissão de Apreciação, nos termos do n.º 2 do artigo 7. -/
theorem Spent_20406 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings