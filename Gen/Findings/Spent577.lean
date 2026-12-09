import PtLaw.Basic
import Gen.Acts.S577
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 34/1993 art. 6 (anexo10): a) Até 31 de Dezembro de 1992, no que se refere aos produtos enumerados no anexo A; b) Até 31 de Dezembro de 1995, no que se refere aos produtos enumerados no anexo B. -/
theorem Spent_21159 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 33/1993 art. 6 (anexo12): a) Até 31 de Dezembro de 1992, no que se refere aos produtos enumerados no anexo A; b) Até 31 de Dezembro de 1995, no que se refere aos produtos enumerados no anexo B. -/
theorem Spent_21160 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 340/1993 art. 18 (decreto): Até ao dia 26 de Novembro de 1993 os candidatos serão notificados, pelo correio, acerca da decisão proferida sobre o seu pedido e respectivos fundamentos. -/
theorem Spent_21161 : dateBefore 26 11 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 373/1993 art. 11 (decreto): 1 - Os bombeiros sapadores promovidos após 1 de Outubro de 1989 serão integrados em escalão da nova categoria a que corresponda um índice de valor não inferior a 10 pontos relativamente àquele a que teriam direito pela p -/
theorem Spent_21162 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 377/1993 art. 14 (anexo): Nas parcelas de vinha plantadas anteriormente à publicação do presente Estatuto e até 31 de Dezembro de 1995, é excepcionalmente admitido um encepamento em que a casta Arinto represente um mínimo de 65%, sendo também aut -/
theorem Spent_21163 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings