import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S280
import Gen.Acts.S284
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 834/1974 art. 6 (decreto):  própria portaria, devendo observar-se previamente o disposto na parte final do artigo 4.º do Decreto-Lei n.º 656/74, de 23 de Novembro, enquanto vigorar. 2. Poderá també -/
theorem DeadRef_4731 : citesRevoked a114844 "decreto" "6" a114295 { act := "DL 656/1974", art := "4", sub := "", ctx := "" } := by decide +kernel

/-- DL 27/1975 art. 1 (decreto): 1. A avaliação, nos termos do artigo 21.º do Decreto-Lei n.º 445/74, de 12 de Setembro, relativamente a fogos integrados  -/
theorem DeadRef_4732 : citesRevoked a114992 "decreto" "1" a596 { act := "DL 445/1974", art := "21", sub := "", ctx := "" } := by decide +kernel

/-- DL 27/1975 art. 1 (decreto):  direito de recurso relativamente à parte do prédio não abrangida pelo n.º 1 do artigo 21.º do Decreto-Lei n.º 445/74. 3. Iniciadas as diligências para a avaliação de todo -/
theorem DeadRef_4733 : citesRevoked a114992 "decreto" "1" a596 { act := "DL 445/1974", art := "21", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 27/1975 art. 2 (decreto):  e documentos anexos apresentados nas câmaras municipais, de conformidade com o artigo 21.º do Decreto-Lei n.º 445/74, serão remetidos, após a sua recepção, à respectiva r -/
theorem DeadRef_4734 : citesRevoked a114992 "decreto" "2" a596 { act := "DL 445/1974", art := "21", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings