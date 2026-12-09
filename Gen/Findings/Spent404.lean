import PtLaw.Basic
import Gen.Acts.S404
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 280/1981 art. 16 (decreto): 1 - ... 2 - O fundo de reserva legal é tomado com base na afectação obrigatória de 10% dos lucros apurados em cada exercício, até ao limite previsto no artigo 72.º do Decreto-Lei n.º 42641, isto é, 50% do capital social, -/
theorem Spent_20612 : dateBefore 1 10 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 46/1981 art. 5 (decreto): 1 - O conselho de gerência é composto pelo presidente e até 4 vogais, nomeados por períodos de três anos, renováveis, pelo Conselho de Ministros, sob proposta do Ministro dos Transportes e Comunicações, com a audiência p -/
theorem Spent_20613 : dateBefore 25 9 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings