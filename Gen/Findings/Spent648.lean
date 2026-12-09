import PtLaw.Basic
import Gen.Acts.S648
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 174/1999 art. único (decreto): É prorrogado até 1 de Julho de 1998 o regime previsto no n.º 3 do artigo 4.º de Decreto-Lei n.º 440/89, de 27 de Dezembro, com a redacção que lhe foi dada pelo Decreto-Lei n.º 219/96, de 22 de Novembro. Visto e aprovado  -/
theorem Spent_21448 : dateBefore 12 5 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 183/1999 art. 4 (decreto): Os alimentos compostos para animais comercializados antes da entrada em vigor do presente diploma e que, por essa razão, não se encontrem conformes com as disposições agora aprovadas, nomeadamente nas disposições de rotu -/
theorem Spent_21449 : dateBefore 30 6 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings