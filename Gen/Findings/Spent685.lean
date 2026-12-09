import PtLaw.Basic
import Gen.Acts.S685
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 317/2001 art. 8 (decreto): A assembleia geral da SetúbalPolis deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros -/
theorem Spent_21578 : dateBefore 29 11 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1428-A/2001 art. 20 (decreto): 1 - ... 2 - Nas situações referidas no número anterior, caso se verifique excedido o limite de 10%, as licenças atribuídas às entidades participantes e, no caso da alínea b), às entidades participadas estão sujeitas à co -/
theorem Spent_21579 : dateBefore 31 3 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 29-A/2001/M art. 35 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2002 que digam respeito a cobranças efectuadas em 2001 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2001. -/
theorem Spent_21580 : dateBefore 31 3 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings