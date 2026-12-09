import PtLaw.Basic
import Gen.Acts.S902
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 12/2018 art. 2 (decreto): É prorrogado até 30 de junho de 2018 o prazo previsto no n.º 1 do artigo 9.º do Decreto-Lei n.º 19/2017, de 14 de fevereiro. -/
theorem Spent_22389 : dateBefore 30 6 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 28/2018 art. 2 (decreto): 1 - Excecionalmente, é permitido às embarcações licenciadas para cerco e sujeitas à obrigação de preenchimento de diário de pesca, descarregar, em cada viagem, num limite de 20 viagens até ao final de 2018, percentagem d -/
theorem Spent_22390 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 29/2018 art. 8 (decreto): Na progressão ao 5.º e 7.º escalões a realizar no ano de 2018 aplicam-se as seguintes regras: a) O procedimento previsto no n.º 1 do artigo 5.º inicia-se em fevereiro; b) Para os efeitos da alínea b) do artigo 6.º fixa-s -/
theorem Spent_22391 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 31/2018 art. 3 (decreto): As escolas básicas a quem foi concedida autorização excecional de funcionamento para o 1.º ciclo do ensino básico até ao final do presente ano letivo, num total de 63 (sessenta e três), são as constantes do anexo ii à pr -/
theorem Spent_22392 : dateBefore 11 1 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings