import PtLaw.Basic
import Gen.Acts.S113
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44312/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1500000$00 no corrente -/
theorem Spent_18812 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44313/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, além dos 500000$00 já processa -/
theorem Spent_18813 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 44333/1962 art. 94 (decreto): Ministério das Finanças, 10 de Maio de 1962. - O Ministro das Finanças, António Manuel Pinto Barbosa. Tabela A (Artigo 18.º do presente estatuto) Esta tabela só tem aplicação para os sócios admitidos até Maio de 1944 (ve -/
theorem Spent_18814 : dateBefore 10 5 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44340/1962 art. 2 (decreto): Seja qual for o valor dos estudos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos aos estudos executados, por virtude do contrato, mais de 29400$00 no corre -/
theorem Spent_18815 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 44360/1962 art. 1 (decreto): De harmonia com o disposto na alínea h) do n.º 4.º da base III e no n.º 2.º da base IV da Lei n.º 2094, de 25 de Novembro de 1958, é autorizado o Ministro das Finanças a negociar com um grupo de bancos americanos um empr -/
theorem Spent_18816 : dateBefore 25 11 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings