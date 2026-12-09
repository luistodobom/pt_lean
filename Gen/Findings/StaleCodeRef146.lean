import PtLaw.Basic
import Gen.Acts.S057
import Gen.Acts.S146
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 46001/1964 art. 4 (decreto): so a rever, seguindo-se na instrução e julgamento os trâmites estabelecidos nos artigos 171.º a 185.º do Regulamento de Disciplina Militar que forem aplicáveis. § único. Serão recus -/
theorem StaleCodeRef_3906 : citesMissing a90834 "decreto" "4" a3920 { act := "LO 2/2009", art := "171", sub := "", ctx := "" } := by decide +kernel

/-- DL 46001/1964 art. 4 (decreto): so a rever, seguindo-se na instrução e julgamento os trâmites estabelecidos nos artigos 171.º a 185.º do Regulamento de Disciplina Militar que forem aplicáveis. § único. Serão recus -/
theorem StaleCodeRef_3907 : citesMissing a90834 "decreto" "4" a3920 { act := "LO 2/2009", art := "185", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings