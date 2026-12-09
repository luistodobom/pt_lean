import PtLaw.Basic
import Gen.Acts.S942
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 182/2021 art. 2 (decreto): O artigo 9.º da Portaria n.º 138-B/2021, de 30 de junho, na sua redação atual, passa a ter a seguinte redação: «Artigo 9.º [...] A presente portaria entra em vigor no dia 1 de julho e vigora até ao dia 30 de setembro de  -/
theorem Spent_22611 : dateBefore 30 9 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 21/2021 art. 11 (decreto): A Convenção-Quadro estará aberta à assinatura de todos os Estados-Membros da Comunidade Ibero-Americana até o dia 31 de dezembro de 2021. -/
theorem Spent_22612 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 208-A/2021 art. 2 (decreto): É aditado à Portaria n.º 301-A/2018, de 23 de novembro, na sua redação atual, o artigo 2.º-A, com a seguinte redação: «Artigo 2.º-A Redução extraordinária do imposto sobre os produtos petrolíferos e energéticos 1 - Até 3 -/
theorem Spent_22613 : dateBefore 31 1 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings