import PtLaw.Basic
import Gen.Acts.S458
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 115-C/1985 art. 6 (decreto): Durante os anos de 1985, 1986 e 1987, ficam isentos do imposto de mais-valias os ganhos realizados através do aumento de capital das sociedades anónimas, em comandita por acções ou por quotas, mediante incorporação de re -/
theorem Spent_20775 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings