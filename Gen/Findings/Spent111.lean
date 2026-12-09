import PtLaw.Basic
import Gen.Acts.S111
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44203/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas mais de 1241009$30 no corrente ano e 600000$00, ou o que -/
theorem Spent_18792 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44215/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 1200000$00 no corrente -/
theorem Spent_18793 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44216/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 700000$00 no corrente  -/
theorem Spent_18794 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44231/1962 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 430000$00 no corrente  -/
theorem Spent_18795 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44238/1962 art. 2 (decreto): Em consequência do prazo fixado para a execução da obra de construção do edifício, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos ao autor do projecto, por virtude do contrato a -/
theorem Spent_18796 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 44242/1962 art. 7 (decreto): (transitório). Nos anos de 1961 e 1962, as admissões definitiva e provisória, referidas nos artigos 5.º e 6.º, podem fazer-se no posto de primeiro-sargento e entre candidatos civis de idade não superior a 32 anos. Publiq -/
theorem Spent_18797 : dateBefore 20 3 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 44250/1962 art. 4 (decreto): A tomadora do empréstimo será, para os devidos e legais efeitos, considerada proprietária com plenos direitos e fiel depositária das promissórias durante a sua validade contratual, não lhe sendo aplicável, por isso, o n. -/
theorem Spent_18798 : dateBefore 30 12 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings