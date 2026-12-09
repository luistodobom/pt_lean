import PtLaw.Basic
import Gen.Acts.S208
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 49132/1969 art. 8 (decreto): 1. Os componentes dos grupos de trabalho ad hoc constituídos ao abrigo de disposições legais vigentes à data da publicação deste diploma terão direito ao abono das gratificações e senhas de presença correspondentes à act -/
theorem Spent_19766 : dateBefore 19 3 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 49153/1969 art. 11 (decreto): ... 5. Os vencimentos e remunerações estabelecidos nos números anteriores serão abonados a partir de 1 de Janeiro de 1969, salvo quanto aos professores de serviço eventual do 1.º ao 9.º grupos e de Religião e Moral dos l -/
theorem Spent_19767 : dateBefore 1 1 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings