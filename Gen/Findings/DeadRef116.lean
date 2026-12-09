import PtLaw.Basic
import Gen.Acts.S101
import Gen.Acts.S116
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 44495/1962 art. 1 (decreto): as, de harmonia com o disposto na alínea a) do § 1.º e na alínea b) do § 2.º do artigo 14.º do Decreto-Lei n.º 43777, de 3 de Julho de 1961, serão entregue na Caixa Geral  -/
theorem DeadRef_3841 : citesRevoked a86059 "decreto" "1" a83754 { act := "DL 43777/1961", art := "14", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings