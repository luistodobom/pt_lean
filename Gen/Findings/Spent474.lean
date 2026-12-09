import PtLaw.Basic
import Gen.Acts.S474
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 6/1986/M art. 21 (decreto): 1 - Os docentes referidos na segunda parte da alínea c) do n.º 1 do artigo 2.º deste diploma poderão, se o desejarem, concorrer ao concurso regulamentado pelo presente diploma no ano de 1986, só podendo voltar a fazê-lo  -/
theorem Spent_20832 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings