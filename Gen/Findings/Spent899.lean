import PtLaw.Basic
import Gen.Acts.S899
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 272-B/2017 art. 2 (anexo): Os apoios previstos no presente Regulamento têm como finalidade compensar os armadores e pescadores pela cessação da atividade da frota que pesca lagostim, no ano de 2017, determinada ao abrigo da alínea b) do n.º 1 do a -/
theorem Spent_22375 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 272-B/2017 art. 7 (anexo): 1 - A paragem das embarcações tem caráter obrigatório e decorre pelo período de 30 dias, iniciando-se às 00:00 horas de dia 15 de setembro de 2017 e terminando às 24:00 horas de dia 14 de outubro de 2017. 2 - A cessação  -/
theorem Spent_22376 : dateBefore 14 10 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 275/2017 art. 1 (decreto): A presente portaria estabelece limitações à captura e descarga de biqueirão (Engraulis encrasicholus) na subzona 9 do Conselho Internacional de Exploração do Mar com o objetivo de gerir a quota disponível até 31 de dezem -/
theorem Spent_22377 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 304/2017 art. 2 (decreto): É aditado o artigo 4.º-A à Portaria n.º 71/2016, de 5 de abril, com a seguinte redação: «Artigo 4.º-A Pedido de pagamento O pedido de pagamento dos investimentos efetuados ao abrigo da presente portaria é apresentado até -/
theorem Spent_22379 : dateBefore 30 6 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings