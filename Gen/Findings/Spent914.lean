import PtLaw.Basic
import Gen.Acts.S914
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 72-B/2019 art. 8 (decreto): Relativamente ao período de tributação iniciado em ou após 1 de janeiro de 2018, o pedido de redução do quantitativo da matéria coletável deve ser apresentado até ao final do primeiro trimestre de 2019. -/
theorem Spent_22444 : dateBefore 1 1 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2/2019/M art. 14 (decreto): 1 - Os fundos de maneio podem ser constituídos por um valor a definir pelos órgãos dirigentes dos serviços e organismos que tenham autorização para aprovar a respetiva despesa, até ao limite máximo de um duodécimo da res -/
theorem Spent_22445 : dateBefore 27 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2/2019/M art. 19 (decreto): 1 - No ano de 2019, a aquisição, a permuta, a locação financeira, bem como o aluguer de duração superior a 30 dias de veículos a motor, destinados ao transporte de pessoas e bens ou para outros fins, incluindo ambulância -/
theorem Spent_22446 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings