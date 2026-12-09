import PtLaw.Basic
import Gen.Acts.S330
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 82/1977 art. 11 (decreto): As estipulações do presente Acordo serão aplicáveis, após a expiração da sua validade, aos arranjos e medidas concluídos e introduzidos durante a validade do presente Acordo, mas não realizados ou que não foram inteirame -/
theorem Spent_20354 : dateBefore 29 6 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 239/1977 art. 4 (decreto): Aos majores e capitães que tenham passado à situação de reserva por terem atingido o respectivo limite de idade é garantida a continuação na efectividade de serviço até completarem o tempo de trinta e seis anos, desde qu -/
theorem Spent_20355 : dateBefore 3 6 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings