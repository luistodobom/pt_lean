import PtLaw.Basic
import Gen.Acts.S614
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 200/1996 art. 3 (decreto): Para efeitos do disposto no artigo anterior, consideram-se micro e pequenas empresas as que no ano de 1996 tenham um número médio de trabalhadores superior a 3 e inferior a 20 e um volume de negócios não superior a 50000 -/
theorem Spent_21324 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 15/1996/M art. 36 (decreto): O ano social das associações de regantes corresponde ao ano civil, excepto durante o primeiro exercício, que compreenderá o tempo decorrido entre a data da constituição da associação e 31 de Dezembro do ano seguinte. Apr -/
theorem Spent_21325 : dateBefore 31 10 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings