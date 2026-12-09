import PtLaw.Basic
import Gen.Acts.S527
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 95/1989 art. único (decreto): Fica o Governo autorizado a emitir em 1989 um empréstimo interno até ao limite máximo de 20 milhões de contos, que acresce ao montante fixado no artigo 6.º da Lei n.º 114/88, de 30 de Dezembro, destinado exclusivamente à -/
theorem Spent_20963 : dateBefore 18 11 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings