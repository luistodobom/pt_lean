import PtLaw.Basic
import Gen.Acts.S292
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 332/1975 art. 1 (decreto): As passagens à situação de reserva dos tenentes do serviço de material Aquiles dos Santos Costa, Fortunato Cabrita do Rosário e António Marreiros Rato Sepúlveda, ocorridas, respectivamente, em 12 de Junho e 12 de Setembr -/
theorem Spent_20204 : dateBefore 27 6 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 332/1975 art. 5 (decreto): Dado que as vagas originadas pela passagem à situação de reserva dos oficiais em causa foram oportunamente movimentadas, devem os mesmos oficiais ser considerados supranumerários desde a data daquela mudança de situação  -/
theorem Spent_20205 : dateBefore 24 6 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 368/1975 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Junta de Energia Nuclear despender com pagamentos relativos aos trabalhos executados, por virtude do contrato, mais de 2800000$00 no corrente ano e 497640$00, ou o -/
theorem Spent_20206 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 369/1975 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Junta de Energia Nuclear despender com pagamentos relativos aos trabalhos executados, por virtude do contrato, mais de 3000000$00 no corrente ano e 692089$40, ou o -/
theorem Spent_20207 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings