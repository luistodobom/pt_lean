import PtLaw.Basic
import Gen.Acts.S623
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 13-A/1997/A art. 11 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio,  -/
theorem Spent_21366 : dateBefore 31 1 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 14/1997/M art. 12 (decreto): No ano de 1997 a aquisição, a permuta e a locação financeira, bem como o aluguer por prazo superior a 60 dias, de veículos com motor destinados ao transporte de pessoas e bens, incluindo ambulâncias, pelos serviços da ad -/
theorem Spent_21367 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 177/1997 art. 2 (decreto): 1 - A conversão restringir-se-á aos créditos por dívidas vencidas até 31 de Julho de 1996 e pelos respectivos juros de mora que não sejam satisfeitos por qualquer das formas de pagamento previstas no Decreto-Lei n.º 124/ -/
theorem Spent_21368 : dateBefore 31 7 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings