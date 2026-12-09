import PtLaw.Basic
import Gen.Acts.S136
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45476/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1565899$30 no corrente -/
theorem Spent_19070 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45477/1963 art. 2 (decreto): Como consequência da prorrogação a que se refere o artigo anterior, fica a Direcção-Geral dos Edifícios e Monumentos Nacionais autorizada a despender no ano de 1964, com pagamentos relativos à mencionada obra, a quantia  -/
theorem Spent_19071 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45478/1963 art. 2 (decreto): 479850$00 no ano de 1964; 1119650$00 no ano de 1965. § único. Às importâncias fixadas para cada ano acrescem os saldos dos anos anteriores. Publique-se e cumpra-se como nele se contém. Paços do Governo da República, 28 d -/
theorem Spent_19072 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45479/1963 art. 2 (decreto): Seja qual foi o valor das obras a realizar, não poderá a Comissão Administrativa do Plano de Obras da Cidade Universitária de Coimbra despender com pagamentos relativos aos trabalhos executados, por virtude do contrato,  -/
theorem Spent_19073 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings