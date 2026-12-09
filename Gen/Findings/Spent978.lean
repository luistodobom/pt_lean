import PtLaw.Basic
import Gen.Acts.S978
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 42/2025 art. 13 (decreto): Para efeitos de eventual renovação, o Programa é avaliado até ao final do 1.º semestre de 2026. Visto e aprovado em Conselho de Ministros de 7 de março de 2025. - Paulo Artur dos Santos de Castro de Campos Rangel - Joaqu -/
theorem Spent_22851 : dateBefore 21 3 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43/2025 art. 4 (decreto): 1 - A regulamentação prevista no Decreto-Lei n.º 41/2022, de 17 de junho, com a redação introduzida pelo presente decreto-lei, deve ser emitida no prazo de 30 dias a contar da data da entrada em vigor do presente decreto -/
theorem Spent_22852 : dateBefore 21 6 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 35/2025 art. 2 (decreto): O artigo 3.º da Lei n.º 48/2019, de 8 de julho, passa a ter a seguinte redação: «Artigo 3.º [...] 1 - [...] a) Os embriões resultantes de doações anteriores ao dia 7 de maio de 2018 e utilizados até 10 anos após a entrad -/
theorem Spent_22853 : dateBefore 7 5 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings