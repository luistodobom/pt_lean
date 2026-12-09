import PtLaw.Basic
import Gen.Acts.S241
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 621/1971 art. 3 (decreto):  36.º do Decreto n.º 18381. Marcello Caetano - Horácio José de Sá Viana Rebelo - João Augusto Dias Rosas. Promulgado em 00 de Dezembro de 1971. Publique-se. O Presidente da República, AMÉRICO DEUS RODRIGUES THOMAZ. -/
theorem BadDate_17423 : impossibleDate 0 12 1971 := by decide

end PtLaw.Findings