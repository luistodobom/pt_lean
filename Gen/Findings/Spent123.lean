import PtLaw.Basic
import Gen.Acts.S123
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44829/1962 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá o conselho administrativo da Direcção do Serviço de Fortificações e Obras Militares despender com pagamentos relativos ao trabalho executado, por virtude do cont -/
theorem Spent_18916 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44835/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 300000$00 no corrente  -/
theorem Spent_18917 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44836/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa das Novas Instalações para as Forças Armadas despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 15000 -/
theorem Spent_18918 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 44854/1963 art. 13 (decreto): Todas as receitas serão depositadas na Caixa Geral de Depósitos, Crédito e Previdência, na conta especial denominada "Fundo de Socorro Social», à ordem da Direcção-Geral da Assistência, que as contabilizará, bem como as  -/
theorem Spent_18919 : dateBefore 31 5 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings