import PtLaw.Basic
import Gen.Acts.S009
import Gen.Acts.S418
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 400/1982 art. 7 (decreto): ceu, por exemplo, em França, onde a lei de 11 de Julho de 1970 (que modificou o artigo 723.º do Código de Processo Penal) autorizou o tribunal a decidir desde logo a sujeiç -/
theorem StaleCodeRef_6283 : citesMissing a145866 "decreto" "7" a801 { act := "DL 78/1987", art := "723", sub := "", ctx := "" } := by decide +kernel

/-- Lei 26/1982 art. 9 (decreto): ruturação Fundiária, competindo-lhe graduar a multa de acordo com o disposto no artigo 553.º do Código de Processo Penal e notificar os transgressores, por carta registada  -/
theorem StaleCodeRef_6288 : citesMissing a145869 "decreto" "9" a801 { act := "DL 78/1987", art := "553", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings