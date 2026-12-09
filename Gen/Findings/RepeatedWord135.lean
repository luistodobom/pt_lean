import PtLaw.Basic
import Gen.Acts.S135
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45427/1963 art. 3 (decreto):  m. Paços do Governo da República, 12 de Dezembro de 1963. - AMÉRICO DEUS RODRIGUES THOMAZ - António de de Oliveira Salazar - António Manuel Pinto Barbosa - Carlos Gom  -/
theorem RepeatedWord_19043 : repeatedWord " m. Paços do Governo da República, 12 de Dezembro de 1963. - AMÉRICO DEUS RODRIGUES THOMAZ - António de de Oliveira Salazar - António Manuel Pinto Barbosa - Carlos Gom " "de" := by decide +kernel

/-- DL 45466/1963 art. 35 (decreto):  1) As quotas anuais de exportação serão fixadas e e ajustadas mediante alteração, na mesma percentagem, da quota  -/
theorem RepeatedWord_19065 : repeatedWord " 1) As quotas anuais de exportação serão fixadas e e ajustadas mediante alteração, na mesma percentagem, da quota " "e" := by decide +kernel

end PtLaw.Findings