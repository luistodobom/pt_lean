import PtLaw.Basic
import Gen.Acts.S239
import Gen.Acts.S268
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 9/1974 art. 19 (decreto): r: a) Um subdirector dos portos, sendo-lhe aplicável o disposto na alínea f) do artigo 30.º do Decreto-Lei n.º 488/71, de 9 de Novembro, e no artigo 40.º do Decreto-Lei n. -/
theorem DeadRef_4620 : citesRevoked a112110 "decreto" "19" a106354 { act := "DL 488/1971", art := "30", sub := "f", ctx := "" } := by decide +kernel

end PtLaw.Findings