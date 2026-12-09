import PtLaw.Basic
import Gen.Acts.S008
import Gen.Acts.S185
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47953/1967 art. 44 (decreto): opriedade ou de sua transmissão obedecerá, na parte aplicável, ao disposto, nos artigos 181.º e 182.º do Código do Registo Predial, com as modificações previstas nos números seguint -/
theorem StaleCodeRef_4041 : citesMissing a97112 "decreto" "44" a714 { act := "DL 224/1984", art := "181", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 47953/1967 art. 44 (decreto): opriedade ou de sua transmissão obedecerá, na parte aplicável, ao disposto, nos artigos 181.º e 182.º do Código do Registo Predial, com as modificações previstas nos números seguint -/
theorem StaleCodeRef_4042 : citesMissing a97112 "decreto" "44" a714 { act := "DL 224/1984", art := "182", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 47953/1967 art. 47 (decreto): serão mencionados o nome do requerente, nem os requisitos previstos no n.º 2 do artigo 201.º do Código do Registo Predial. 3. É aplicável aos averbamentos o disposto nos n. -/
theorem StaleCodeRef_4043 : citesMissing a97112 "decreto" "47" a714 { act := "DL 224/1984", art := "201", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings