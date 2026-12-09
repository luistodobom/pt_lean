import PtLaw.Basic
import Gen.Acts.S401
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 11/1981 art. 1 (decreto): Fica o Governo autorizado, através do Ministro das Finanças e do Plano, a celebrar com o Banco Europeu de Investimentos empréstimos e outras operações de crédito até ao montante de 150 milhões de unidades de conta europe -/
theorem Spent_20600 : dateBefore 7 10 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 39/1981/A art. 30 (decreto): 1 - O disposto no capítulo IV é aplicável às situações de acumulação constituídas à data da entrada em vigor do presente diploma, as quais serão confirmadas, extintas ou alteradas até 31 de Julho de 1981, atento o regime -/
theorem Spent_20603 : dateBefore 31 7 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings