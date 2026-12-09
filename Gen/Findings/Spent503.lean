import PtLaw.Basic
import Gen.Acts.S503
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 250/1988 art. 2 (decreto): As tabelas salariais tornadas aplicáveis pela presente portaria produzirão efeitos desde 1 de Janeiro de 1988, podendo os encargos resultantes da retroactividade ser satisfeitos em prestações mensais, de igual montante,  -/
theorem Spent_20897 : dateBefore 12 4 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 144/1988 art. 10 (decreto): Considera-se prorrogado o regime de instalação do Hospital de Sant'Ana desde o dia 31 de Agosto de 1985 até à data da entrada em vigor do presente diploma. Visto e aprovado em Conselho de Ministros de 31 de Março de 1988 -/
theorem Spent_20898 : dateBefore 12 4 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings