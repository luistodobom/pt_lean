import PtLaw.Basic
import Gen.Acts.S755
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Regimento 1/2007 art. 268 (decreto): 1 - A Conferência de Líderes decide até 15 de Setembro de 2007 a composição das comissões parlamentares permanentes, de acordo com os artigos 29.º e 30.º 2 - O disposto no artigo 143.º não se aplica às iniciativas legisl -/
theorem Spent_21803 : dateBefore 15 9 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 47/2007 art. 51 (anexo2): 1 - As alterações introduzidas pela presente lei aplicam-se apenas aos pedidos de apoio judiciário que sejam formulados após o dia 1 de Setembro de 2004. 2 - Aos processos de apoio judiciário iniciados até à entrada em v -/
theorem Spent_21804 : dateBefore 1 9 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings