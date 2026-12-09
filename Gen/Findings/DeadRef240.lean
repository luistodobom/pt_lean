import PtLaw.Basic
import Gen.Acts.S240
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 543/1971 art. 13 (decreto): dão comprovativa de a sua construção ter sido autorizada nos termos do n.º 1 do artigo 11.º 2. Os navios de comércio construídos no estrangeiro não poderão ser objecto de  -/
theorem DeadRef_4337 : citesRevoked a106541 "decreto" "13" a106541 { act := "DL 543/1971", art := "11", sub := "n1", ctx := "decreto" } := by decide +kernel

/-- DL 543/1971 art. 13 (decreto): va de a sua construção ou importação ter sido autorizada nos termos do n.º 1 do artigo 11.º -/
theorem DeadRef_4338 : citesRevoked a106541 "decreto" "13" a106541 { act := "DL 543/1971", art := "11", sub := "n1", ctx := "decreto" } := by decide +kernel

end PtLaw.Findings