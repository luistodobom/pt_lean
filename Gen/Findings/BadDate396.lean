import PtLaw.Basic
import Gen.Acts.S396
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44/1981 art. 3 (decreto): José Pereira Pinto Balsemão - João António de Morais Leitão - José Carlos Pinto Soromenho Viana Baptista. Promulgado em 0 de Março de 1981. Publique-se. O Presidente da República, ANTÓNIO RAMALHO EANES. -/
theorem BadDate_17424 : impossibleDate 0 3 1981 := by decide

end PtLaw.Findings