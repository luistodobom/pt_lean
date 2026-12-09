import PtLaw.Basic
import Gen.Acts.S913
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 37/2019 art. 2 (decreto): 1 - Excecionalmente, é permitido às embarcações licenciadas para cerco e sujeitas à obrigação de preenchimento de diário de pesca descarregar, em cada viagem, num limite de 20 viagens até ao final de 2019, percentagem de -/
theorem Spent_22441 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 45/2019 art. 3 (decreto): As escolas básicas a quem foi concedida autorização excecional de funcionamento para o 1.º ciclo do ensino básico até ao final do presente ano letivo, num total de 54 (cinquenta e quatro), são as constantes do anexo ii à -/
theorem Spent_22442 : dateBefore 16 1 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 48-A/2019 art. 3 (decreto): A presente requisição civil produz efeitos até ao dia 28 de fevereiro de 2019. -/
theorem Spent_22443 : dateBefore 28 2 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings