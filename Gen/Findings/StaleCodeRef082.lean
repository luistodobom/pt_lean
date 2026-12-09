import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S057
import Gen.Acts.S082
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 42825/1960 art. 3 (decreto): Serão impostas as penas do artigo 421.º do Código Penal aos depositários que alienarem, modificarem, destruírem ou desc -/
theorem StaleCodeRef_3764 : citesMissing a80621 "decreto" "3" a1040 { act := "DL 48/1995", art := "421", sub := "", ctx := "" } := by decide +kernel

/-- DL 42835/1960 art. único (decreto): enham estado presas, e ainda as suspensas das funções de serviço, nos termos do artigo 170.º do Regulamento de Disciplina Militar, serão indemnizadas dos vencimentos e mais -/
theorem StaleCodeRef_3765 : citesMissing a80656 "decreto" "único" a3920 { act := "LO 2/2009", art := "170", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings