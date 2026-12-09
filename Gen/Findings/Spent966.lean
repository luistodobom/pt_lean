import PtLaw.Basic
import Gen.Acts.S966
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 91/2023 art. 11 (decreto): O artigo 7.º do Decreto-Lei n.º 80-A/2022, de 25 de novembro, na sua redação atual, passa a ter a seguinte redação: «Artigo 7.º [...] Até 31 de dezembro de 2024 não é devida, nos contratos de crédito abrangidos pelo pres -/
theorem Spent_22779 : dateBefore 31 12 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings