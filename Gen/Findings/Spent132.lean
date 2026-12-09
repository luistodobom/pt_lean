import PtLaw.Basic
import Gen.Acts.S132
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto lei 45292/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 170000$00 no corrente  -/
theorem Spent_19010 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45292/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 170000$00 no corrente  -/
theorem Spent_19011 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45300/1963 art. 1 (decreto): Para execução do programa de realizações do porto de Leixões, integrado no II Plano de Fomento, é a Administração dos Portos do Douro e Leixões autorizada a contrair, no ano de 1963, o empréstimo de 14800 contos, mediant -/
theorem Spent_19012 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45314/1963 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos ao corrente ano, por virtude dos respectivos contratos, mais de 485000$0 -/
theorem Spent_19013 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45315/1963 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude do contrato, mais de 700000$00 no corrente  -/
theorem Spent_19014 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings