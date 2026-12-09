import PtLaw.Basic
import Gen.Acts.S621
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 151/1997 art. 4 (decreto): 1 - Os pedidos de empréstimo deverão ser apresentados às instituições referidas no artigo anterior até 31 de Julho de 1997. 2 - O prazo para contratação dos empréstimos termina em 30 de Setembro de 1997. -/
theorem Spent_21363 : dateBefore 30 9 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 151-A/1997 art. 1 (decreto): 1 - É dissolvida, com efeitos reportados a 31 de Maio de 1997, a CRCB - Companhias Reunidas de Congelados de Bacalhau, S. A., adiante designada por CRCB, S. A. 2 - A dissolução da CRCB, S. A., não carece de escritura púb -/
theorem Spent_21364 : dateBefore 31 7 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 19/1997 art. 13 (decreto): No ano de 1997, e apenas para efeitos de recenseamento provisório e em território nacional, ocorrerá um período extraordinário de recenseamento entre 1 e 15 de Julho, com vista à inscrição de todos os cidadãos que tenham -/
theorem Spent_21365 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings