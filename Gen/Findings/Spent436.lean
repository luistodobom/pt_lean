import PtLaw.Basic
import Gen.Acts.S436
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 77/1983 art. 3 (decreto): Nos concelhos referidos no artigo anterior e até à entrada em vigor do Decreto Regulamentar n.º 39/80 o abate de coelhos efectuar-se-á em estabelecimentos autorizados provisoriamente pela Direcção-Geral de Pecuária e Jun -/
theorem Spent_20704 : dateBefore 12 10 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings