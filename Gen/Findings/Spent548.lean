import PtLaw.Basic
import Gen.Acts.S548
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47/1991 art. 1 (decreto): Cláusula 3.ª ... 1) A primeira em 15 de Setembro de 1998 e a última em 15 de Março de 2008, tratando-se das dívidas de capital e juros contratuais, referidas nos pontos 1), 2) e 3) da cláusula 1.ª; ... Cláusula 8.ª As Pa -/
theorem Spent_21025 : dateBefore 15 3 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 39/1991 art. 1 (decreto): Aos cidadãos abrangidos pelo regime transitório especial estabelecido na Lei n.º 6/85, de 4 de Maio, que hajam deduzido o respectivo pedido de declaração de objecção de consciência até 26 de Dezembro de 1988 é atribuído  -/
theorem Spent_21027 : dateBefore 26 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings