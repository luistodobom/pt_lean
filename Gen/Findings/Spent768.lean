import PtLaw.Basic
import Gen.Acts.S768
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 701/2008 art. 13 (decreto): Compete ao IFAP, I. P.: a) Elaborar e divulgar os procedimentos administrativos de suporte ao pagamento; b) Participar na divulgação do regime de arranque; c) Após a publicação da decisão da Comissão sobre a taxa de acei -/
theorem Spent_21839 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings