import PtLaw.Basic
import Gen.Acts.S552
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 51/1991 art. 3 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma.  -/
theorem Spent_21037 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 360/1991 art. 24 (decreto): Às sociedades de desenvolvimento regional que venham a constituir-se até 31 de Dezembro de 1992 aplica-se, nos mesmos termos, o regime de benefícios fiscais estabelecido para as sociedades de capital de risco. -/
theorem Spent_21038 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 32/1991/A art. 6 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma.  -/
theorem Spent_21039 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 373/1991 art. 11 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura remuneratória de acordo com a categoria de que são titulares à data da entrada em vigor do presente dipl -/
theorem Spent_21040 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings