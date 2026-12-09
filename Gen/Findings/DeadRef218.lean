import PtLaw.Basic
import Gen.Acts.S195
import Gen.Acts.S213
import Gen.Acts.S218
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 131/1970 art. 96 (decreto): ctiva categoria. 2. Os lugares de terceiro-oficial serão providos nos termos do artigo 27.º do Decreto-Lei n.º 49410, de 24 de Novembro de 1969. 3. Os lugares de escriturá -/
theorem DeadRef_4211 : citesRevoked a102729 "decreto" "96" a101887 { act := "DL 49410/1969", art := "27", sub := "", ctx := "" } := by decide +kernel

/-- DL 149/1970 art. 1 (decreto):  melhor rendimento operacional. 3. A graduação seguirá as normas decorrentes do artigo 43.º da Lei n.º 2135, de 11 de Julho de 1968. Porém, quer a graduação, quer a sua pe -/
theorem DeadRef_4212 : citesRevoked a102798 "decreto" "1" a98876 { act := "Lei 2135/1968", art := "43", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings