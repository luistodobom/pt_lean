import PtLaw.Basic
import Gen.Acts.S069
import Gen.Acts.S884
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 153/2016 art. 1 (decreto): A presente portaria procede ao aditamento dos artigos 32.º-A e 32.º-B à Portaria n.º 343/2015, de 12 de outubro, que define as condições de instalaçã -/
theorem MissingRef_16622 : citesMissing a259687 "decreto" "1" a4930 { act := "Portaria 343/2015", art := "32-A", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 153/2016 art. 1 (decreto): A presente portaria procede ao aditamento dos artigos 32.º-A e 32.º-B à Portaria n.º 343/2015, de 12 de outubro, que define as condições de instalaçã -/
theorem MissingRef_16623 : citesMissing a259687 "decreto" "1" a4930 { act := "Portaria 343/2015", art := "32-B", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings