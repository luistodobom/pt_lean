import PtLaw.Basic
import Gen.Acts.S144
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45852/1964 art. 2 (decreto): Seja qual for o valor dos fornecimentos a efectuar, não poderá a Direcção-Geral da Aeronáutica Civil despender, com pagamentos relativos ao contrato, mais de 276000$00 em 1964 e 185824$00, ou o que se apurar como saldo,  -/
theorem Spent_19135 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45859/1964 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender, com pagamentos relativos à execução do contrato, mais de 200000$00 em 1964 e 620868$60, ou o que se apurar como -/
theorem Spent_19136 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45879/1964 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa do Plano de Obras da Cidade Universitária de Coimbra despender com pagamentos relativos aos trabalhos executados, por virtude do contrato,  -/
theorem Spent_19137 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45894/1964 art. 2 (decreto): Seja qual for o valor dos estudos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos estudos executados, em virtude do contrato, mais de 53333$00 no corren -/
theorem Spent_19138 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45900/1964 art. 5 (decreto): É concedido à lavoura, a título excepcional, durante os anos de 1964 e 1965, e através do Fundo de Abastecimento, um subsídio cujo valor e forma de distribuição serão fixados por despacho do Ministro da Economia. -/
theorem Spent_19139 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45902/1964 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa das Novas Instalações para as Forças Armadas despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 80000 -/
theorem Spent_19140 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings