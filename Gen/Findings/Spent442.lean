import PtLaw.Basic
import Gen.Acts.S442
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 3/1984/M art. 1 (decreto): É proibida, a partir de 1 de Janeiro de 1985, a extracção de areia, gravilha, burgau e demais materiais inertes similares no leito das águas do mar (tal como é definido no artigo 2.º do Decreto-Lei n.º 468/71, de 5 de No -/
theorem Spent_20743 : dateBefore 1 1 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 84/1984 art. 176 (decreto): O primeiro congresso ordinário dos advogados portugueses realizar-se-á até ao final do ano de 1985. O Ministro da Justiça, Rui Manuel Parente de Chancerelle de Machete. -/
theorem Spent_20744 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings