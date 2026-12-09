import PtLaw.Basic
import Gen.Acts.S972
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 51/2024 art. 2 (decreto): 1 - As informações obrigatórias que as farmácias de oficina disponibilizam ao utente sobre o preço dos medicamentos na fatura ou fatura/recibo emitido definidas no n.º 2 do artigo 8.º do Decreto-Lei n.º 307/2007, de 31 d -/
theorem Spent_22817 : dateBefore 1 3 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 53/2024 art. 6 (decreto): 1 - No ano de 2024, os limites gerais de preço de renda por tipologia aplicáveis no âmbito do Programa de Apoio ao Arrendamento podem ser atualizados com base nos coeficientes anuais fixados nos anos de 2021 a 2024. 2 -  -/
theorem Spent_22818 : dateBefore 31 12 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 22/2024 art. 2 (decreto): O artigo 11.º do Decreto-Lei n.º 30-A/2022, de 18 de abril, na sua redação atual, passa a ter a seguinte redação: "Artigo 11.º [...] O presente decreto-lei entra em vigor no dia seguinte ao da sua publicação e vigora até -/
theorem Spent_22819 : dateBefore 31 12 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings