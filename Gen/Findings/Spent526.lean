import PtLaw.Basic
import Gen.Acts.S526
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 376/1989 art. 3 (decreto): A Administração dos Portos de Setúbal e Sesimbra poderá manter durante o ano de 1989 a organização contabilística actual, sem prejuízo da aplicação das demais disposições do respectivo estatuto orgânico, relativas à gest -/
theorem Spent_20961 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings