import PtLaw.Basic
import Gen.Acts.S613
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 177/1996 art. 14 (decreto): 1 - A sociedade dissolve-se, sem prejuízo dos demais casos previstos na lei, pelo decurso do prazo pelo qual é constituída, entrando em liquidação a partir de 1 de Abril de 1998. 2 - A liquidação deve estar encerrada e a -/
theorem Spent_21322 : dateBefore 30 6 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 515/1996 art. 5 (decreto): 1 - Os apoios financeiros à exibição cinematográfica concedidos ao abrigo do presente diploma são atribuídos mediante concurso. 2 - O prazo de apresentação das candidaturas inicia-se no 1.º dia útil seguinte à publicação -/
theorem Spent_21323 : dateBefore 31 3 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings