import PtLaw.Basic
import Gen.Acts.S645
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 9/1999/M art. 33 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2000 que digam respeito a cobranças efectuadas em 1999 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 1999. -/
theorem Spent_21435 : dateBefore 31 3 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2-A/1999/A art. 11 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio,  -/
theorem Spent_21436 : dateBefore 31 1 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings