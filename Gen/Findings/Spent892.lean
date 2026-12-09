import PtLaw.Basic
import Gen.Acts.S892
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 92-D/2017 art. 2 (decreto): 1 - Excecionalmente, é permitido às embarcações licenciadas para cerco e sujeitas à obrigação de preenchimento de diário de pesca, descarregar, em cada viagem, num limite de 20 viagens até ao final de 2017, percentagem d -/
theorem Spent_22336 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/2017/M art. 14 (decreto): 1 - Os fundos de maneio podem ser constituídos por um valor a definir pelos órgãos dirigentes dos serviços e organismos que tenham autorização para aprovar a respetiva despesa, até ao limite máximo de um duodécimo da res -/
theorem Spent_22337 : dateBefore 27 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/2017/M art. 19 (decreto): 1 - No ano de 2017, a aquisição, a permuta, a locação financeira, bem como o aluguer de duração superior a 30 dias de veículos a motor, destinados ao transporte de pessoas e bens ou para outros fins, incluindo ambulância -/
theorem Spent_22338 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 110/2017 art. 2 (decreto): 1 - No ano de 2017 são aplicáveis os seguintes prazos: a) Apresentação de candidaturas até 8 de maio; b) Divulgação dos premiados no dia 1 de junho; c) A data de entrega dos prémios é fixada por decisão do Ministro do Tr -/
theorem Spent_22339 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 117/2017 art. 2 (decreto): O artigo 6.º da Portaria n.º 46/2015, de 23 de fevereiro, passa a ter a seguinte redação: «Artigo 6.º [...] 1 - O disposto no presente capítulo é aplicável até ao dia 16 de março de 2018. 2 - [...]» -/
theorem Spent_22340 : dateBefore 16 3 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings