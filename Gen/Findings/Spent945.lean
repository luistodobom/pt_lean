import PtLaw.Basic
import Gen.Acts.S945
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 109/2021 art. 2 (decreto): O artigo 8.º do Decreto-Lei n.º 25-B/2021, de 30 de março, passa a ter a seguinte redação: «Artigo 8.º [...] O presente decreto-lei entra em vigor no dia seguinte ao da sua publicação e vigora até 31 de dezembro de 2022. -/
theorem Spent_22625 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 284/2021 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2022, duas emissões comemorativas da moeda corrente -/
theorem Spent_22626 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings