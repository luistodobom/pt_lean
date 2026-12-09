import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S050
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 498/1972 art. 6-B (corpo): aixa Geral de Aposentações, aos quais continuam a aplicar-se as disposições dos artigos 6.º, 11.º e 48.º da referida lei. -/
theorem MissingRef_335 : citesMissing a584 "corpo" "6-B" a3508 { act := "Lei 60/2005", art := "11", sub := "", ctx := "" } := by decide +kernel

/-- DL 498/1972 art. 6-B (corpo): aixa Geral de Aposentações, aos quais continuam a aplicar-se as disposições dos artigos 6.º, 11.º e 48.º da referida lei. -/
theorem MissingRef_336 : citesMissing a584 "corpo" "6-B" a3508 { act := "Lei 60/2005", art := "48", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings