import PtLaw.Basic
import Gen.Acts.S343
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 46/1978 art. 3 (decreto): Fica igualmente autorizada a Imprensa Nacional-Casa da Moeda a cunhar, dentro das quantidades estabelecidas no artigo 1.º, até um limite de 10000 moedas de 25$00, 10000 moedas de 5$00 e 10000 moedas de 2$50 com acabament -/
theorem Spent_20392 : dateBefore 7 3 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings