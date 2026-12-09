import PtLaw.Basic
import Gen.Acts.S589
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 809-E/1994 art. 28 (decreto): Podem ser concedidas ajudas a projectos, com duração, no máximo, até 31 de Dezembro de 1999, que visem o reforço da capacidade técnica e de gestão das OA, incluindo a melhoria da intervenção nas áreas funcionais de prest -/
theorem Spent_21217 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 28/1994 art. 2 (decreto): 1 - O presente Acto de Revisão está aberto à assinatura dos Estados Contratantes até 17 de Junho de 1992. 2 - O presente Acto de Revisão está sujeito a ratificação; os instrumentos de ratificação são depositados junto do -/
theorem Spent_21218 : dateBefore 17 6 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 85/1994 art. 75 (decreto): Nas situações referidas no número anterior, as intervenções realizadas deverão ter sempre um horizonte de exploração até ao ano 2005, não podendo constituir direitos dos seus proprietários ou usufrutuários as desvantagen -/
theorem Spent_21219 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings