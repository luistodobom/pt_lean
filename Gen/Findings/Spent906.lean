import PtLaw.Basic
import Gen.Acts.S906
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 16/2018 art. 4-B (decreto): «2 bis. Cada Parte deve estabelecer e aplicar, o mais tardar até 1 de janeiro de 2019 ou no prazo de três meses a contar da data de entrada em vigor do presente número, consoante a data que for posterior, um sistema de c -/
theorem Spent_22403 : dateBefore 1 1 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 41/2018 art. 14 (decreto): 1 - No âmbito da exploração mineira subterrânea e da perfuração de túneis, até 21 de agosto de 2023, os valores limite de exposição profissional ao dióxido de azoto, ao monóxido de azoto e ao monóxido de carbono são os c -/
theorem Spent_22404 : dateBefore 22 8 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings