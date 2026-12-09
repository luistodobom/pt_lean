import PtLaw.Basic
import Gen.Acts.S157
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46512/1965 art. 3 (decreto): § único. Para os candidatos que, em virtude de concluírem o curso na época de Outubro, não puderam iniciar em 1 do mesmo mês o estágio, este prosseguirá até perfazer o tempo em falta. A prorrogação verificar-se-á no ano  -/
theorem Spent_19262 : dateBefore 2 9 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46526/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 400000$00 no corrente  -/
theorem Spent_19263 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46552/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 648000$00 no corrente  -/
theorem Spent_19264 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46553/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 250000$00 no corrente  -/
theorem Spent_19265 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings