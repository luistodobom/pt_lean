import PtLaw.Basic
import Gen.Acts.S032
import Gen.Acts.S035
import Gen.Acts.S047
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 25/2017 art. 42 (decreto): nto do Estado, salvo quanto aos contratos de prestação de serviços previstos no artigo 51.º do mesmo diploma. 8 - Sempre que os contratos de aquisição de serviços estejam  -/
theorem MissingRef_1729 : citesMissing a2332 "decreto" "42" a3343 { act := "Lei 11/1990", art := "51", sub := "", ctx := "" } := by decide +kernel

/-- DL 40/2017 art. 43 (decreto): ecimento abrangido pelo presente decreto-lei aplicam-se os prazos previstos nos artigos 20.º a 29.º do Decreto-Lei n.º 154/2013, de 5 de novembro. -/
theorem MissingRef_1739 : citesMissing a2333 "decreto" "43" a2131 { act := "DL 154/2013", art := "20", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings