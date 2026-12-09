import PtLaw.Basic
import Gen.Acts.S682
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 243/2001 art. 18 (decreto): 1 - Sem prejuízo das notas 2, 4 e 10 da parte B) do anexo I, as entidades gestoras devem cumprir os valores constantes dos anexos ao presente diploma a partir do dia 25 de Dezembro de 2003, vigorando, até lá, os valores  -/
theorem Spent_21574 : dateBefore 25 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 247/2001 art. 3 (decreto): Até à entrada em vigor do Orçamento do Estado para o ano de 2002 mantém-se a expressão orçamental decorrente da estrutura governativa anterior. -/
theorem Spent_21575 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings