import PtLaw.Basic
import Gen.Acts.S985
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 9/2026/M art. 9 (decreto): 1 - A energia excedentária do autoconsumo pode ser transacionada através da venda direta ao comercializador. 2 - No caso de venda pelo autoconsumidor da energia excedentária à RESPM, o valor do kWh é definido por despach -/
theorem Spent_22875 : dateBefore 30 6 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 105/2026 art. 71 (decreto): A valorização remuneratória prevista no artigo 8.º do Decreto-Lei n.º 111/2024, de 19 de setembro, aplica-se igualmente aos trabalhadores enfermeiros contratados pela Unidade Local de Saúde Amadora/Sintra, E. P. E., desd -/
theorem Spent_22876 : dateBefore 31 3 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 109/2026 art. 1 (decreto): O presente decreto-lei: a) Transpõe para a ordem jurídica interna a Diretiva (UE) 2023/2668 do Parlamento Europeu e do Conselho, de 22 de novembro de 2023, que altera a Diretiva 2009/148/CE, relativa à proteção dos traba -/
theorem Spent_22877 : dateBefore 22 11 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings