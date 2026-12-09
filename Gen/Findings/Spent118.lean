import PtLaw.Basic
import Gen.Acts.S118
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44596/1962 art. 2 (decreto): Seja qual for o valor dos estudos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos estudos executados, por virtude de contrato, mais de 26666$70 no corre -/
theorem Spent_18858 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44630/1962 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender com pagamentos relativos à execução do contrato mais de 18000$00 no corrente ano e 270000$00, ou o que se apurar -/
theorem Spent_18860 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44631/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa de Obras da Santa Casa da Misericórdia de Lisboa despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 5 -/
theorem Spent_18861 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings