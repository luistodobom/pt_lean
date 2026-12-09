import PtLaw.Basic
import Gen.Acts.S140
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45665/1964 art. 2 (decreto): A importância fixada no artigo anterior será satisfeita em conta da dotação do orçamento da despesa extraordinária do Ministério das Obras Públicas destinada a cobrir os encargos com a construção de pousadas, pela seguin -/
theorem Spent_19102 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45666/1964 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa das Novas Instalações para as Forças Armadas despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 10000 -/
theorem Spent_19103 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45670/1964 art. 2 (decreto): Em consequência do prazo fixado para a execução da obra de construção do edifício, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos ao autor do projecto, por virtude do contrato a -/
theorem Spent_19104 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45676/1964 art. 7 (decreto): A taxa do imposto de comércio e indústria aplicável às empresas que nos últimos cinco anos foram sempre colectadas em função do capital poderá ser a utilizada na liquidação do imposto municipal no ano de 1963, acrescida  -/
theorem Spent_19105 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 45688/1964 art. 51 (decreto): As despesas com o pessoal e com a sustentação dos serviços durante o período de instalação são liquidadas por conta dos subsídios atribuídos à A. D. S. E. por força da dotação especialmente descrita para tal fim no capít -/
theorem Spent_19106 : dateBefore 27 4 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45685/1964 art. 13 (decreto): Os encargos do Tesouro com a execução do plano a que se refere o presente diploma, no montante de 5000 contos em cada um dos anos de 1964, 1965 e 1966, poderão ser custeados pelas disponibilidades existentes em saldos de -/
theorem Spent_19107 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45688/1964 art. 51 (decreto): As despesas com o pessoal e com a sustentação dos serviços durante o período de instalação são liquidadas por conta dos subsídios atribuídos à A. D. S. E. por força da dotação especialmente descrita para tal fim no capít -/
theorem Spent_19108 : dateBefore 27 4 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45692/1964 art. 2 (decreto): Seja qual for o valor dos estudos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos estudos executados, por virtude do contrato, mais de 46933$30 no corre -/
theorem Spent_19109 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45693/1964 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 700000$00 no corrente  -/
theorem Spent_19110 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings