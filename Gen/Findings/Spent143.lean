import PtLaw.Basic
import Gen.Acts.S143
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45804/1964 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender com pagamentos relativos à execução do contrato mais de 1950000$00 em 1964 e 949699$20, ou o que se apurar como  -/
theorem Spent_19129 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45809/1964 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Junta Autónoma do Porto de Aveiro despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 850000$00 no corrente ano e 350000$00, o -/
theorem Spent_19130 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45821/1964 art. 2 (decreto): Seja qual for o valor dos estudos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos estudos executados, em virtude do contrato, mais de 100000$00 no corre -/
theorem Spent_19131 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45823/1964 art. 3 (decreto): a) Na província de Angola, até 31 de Julho de 1967, as mercadorias classificadas pelos artigos 107, 112, 118, 121, 301, 302 e 304 da respectiva pauta, quando produzidas por unidades fabris instaladas naquele território u -/
theorem Spent_19132 : dateBefore 31 7 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45826/1964 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 700000$00 no corrente  -/
theorem Spent_19133 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 20699/1964 art. 8 (decreto): § único. Aos contribuintes inscritos até 31 de Dezembro de 1963 é aumentado em 25 por cento o subsídio para que se acham inscritos, continuando, contudo, a pagar as mesmas quotas. -/
theorem Spent_19134 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings