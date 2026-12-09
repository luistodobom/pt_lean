import PtLaw.Basic
import Gen.Acts.S728
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 164/2005 art. 1 (decreto): O presente diploma prorroga, até 31 de Julho de 2006, a vigência das seguintes medidas temporárias de emprego e formação profissional constantes do n.º 2 do artigo 1.º do Decreto-Lei n.º 168/2003, de 29 de Julho: a) Form -/
theorem Spent_21719 : dateBefore 31 7 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 166/2005 art. 2 (decreto): As carreiras dos militares dos quadros permanentes das Forças Armadas são objecto de reestruturação até 31 de Dezembro de 2006. -/
theorem Spent_21720 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 22/2005 art. 25 (decreto): O presente Tratado estará aberto para assinatura na FAO, de 3 de Novembro de 2001 até 4 de Novembro de 2002, a todos os membros da FAO e a todos os Estados que, não sendo membros da FAO, sejam membros da Organização das  -/
theorem Spent_21722 : dateBefore 4 11 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings