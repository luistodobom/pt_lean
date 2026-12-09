import PtLaw.Basic
import Gen.Acts.S789
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 269/2009 art. 1 (decreto): O prazo previsto no n.º 13 do artigo 58.º e no n.º 1 do artigo 63.º da Lei n.º 12-A/2008, de 27 de Fevereiro, para as situações de mobilidade existentes à data da entrada em vigor do presente decreto-lei, pode ser prorro -/
theorem Spent_21928 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings