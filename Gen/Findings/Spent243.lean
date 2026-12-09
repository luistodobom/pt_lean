import PtLaw.Basic
import Gen.Acts.S243
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 49/1972 art. 3 (decreto): 1. A idade mínima exigida para a matrícula no ensino liceal extraordinário é de 16 anos para o 2.º ciclo e de 18 anos para o 3.º ciclo, já completos ou a completar até 31 de Dezembro do ano a que respeita a matrícula. 2. -/
theorem Spent_19927 : dateBefore 28 1 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 72/1972 art. 1 (decreto): Para ocorrer a operações de substituição de financiamentos avalizados pelo Estado, segundo os Decretos-Leis n.os 46372 e 47386, de 9 de Junho de 1965 e 16 de Dezembro de 1966, respectivamente, é a Companhia Mineira do Lo -/
theorem Spent_19929 : dateBefore 16 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings