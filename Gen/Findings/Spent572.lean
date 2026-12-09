import PtLaw.Basic
import Gen.Acts.S572
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 21/1993 art. 33 (decreto): A presente Convenção estará aberta para assinatura a todos os Estados e a qualquer organização regional de integração económica, no Rio de Janeiro, desde 5 de Junho de 1992 até 14 de Junho de 1992 e, na sede das Nações U -/
theorem Spent_21140 : dateBefore 4 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 20/1993 art. 20 (decreto): Esta Convenção estará aberta para a assinatura pelos Estados membros das Nações Unidas, ou por qualquer das suas agências especializadas ou pelos Estados Partes do Estatuto do Tribunal Internacional de Justiça e pelas or -/
theorem Spent_21141 : dateBefore 19 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings