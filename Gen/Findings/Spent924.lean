import PtLaw.Basic
import Gen.Acts.S924
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 3/2020 art. 1 (decreto): É fixado em (euro) 492,00 o valor médio de construção por metro quadrado, para efeitos do artigo 39.º do Código do Imposto Municipal sobre Imóveis, a vigorar no ano de 2020. -/
theorem Spent_22478 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 22/2020 art. 3 (decreto): As escolas básicas a quem foi concedida autorização excecional de funcionamento para o 1.º ciclo do ensino básico até ao final do presente ano letivo, num total de 52 (cinquenta e duas), são as constantes do anexo ii à p -/
theorem Spent_22479 : dateBefore 10 1 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 26/2020 art. 2 (decreto): 1 - Excecionalmente, é permitido às embarcações licenciadas para cerco e sujeitas à obrigação de preenchimento de diário de pesca, descarregar, em cada viagem, num limite de 20 viagens até ao final de 2020, percentagem d -/
theorem Spent_22480 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 40/2020 art. 1 (decreto): É prorrogado até 31 de dezembro de 2020 o regime transitório aplicável aos abastecimentos realizados em ou para instalações de consumo próprio, previsto no n.º 2 do artigo 14.º-B da Portaria n.º 246- A/2016, de 8 de sete -/
theorem Spent_22481 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings