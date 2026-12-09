import PtLaw.Basic
import Gen.Acts.S305
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 146/1976 art. 19 (decreto): 1. O pessoal técnico recrutado durante o período de instalação poderá ser escolhido entre indivíduos que, não possuindo curso superior, ou habilitação exigida pelo Decreto-Lei n.º 49410, de 24 de Novembro de 1969, tenham -/
theorem Spent_20268 : dateBefore 24 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 166/1976 art. único (decreto): 1. Os aumentos de capital, nos termos e com aproveitamento do benefício fiscal criado pelo Decreto-Lei n.º 718/73, de 31 de Dezembro, poderão realizar-se posteriormente a 31 de Dezembro de 1975, desde que os respectivos  -/
theorem Spent_20269 : dateBefore 18 2 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings