import PtLaw.Basic
import Gen.Acts.S154
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46357/1965 art. 2 (decreto): Seja qual for o valor dos trabalhos a realizar, não poderá a Comissão de Construções Hospitalares despender com pagamentos relativos à execução do contrato mais de 4000000$00 em 1965 e 2490300$00, ou o que se apurar como -/
theorem Spent_19240 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 46362/1965 art. 3 (decreto): São isentas de direitos de importação as peças de bombas automáticas (automedidoras) para combustíveis líquidos e lubrificantes, importadas até 31 de Dezembro de 1966 pelos fabricantes nacionais desse tipo de bombas, par -/
theorem Spent_19241 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46386/1965 art. 1 (decreto): É aprovado o Regulamento do Imposto para a Defesa e Valorização do Ultramar, criado pelo artigo 8.º da Lei n.º 2111, de 21 de Dezembro de 1961, e mantido no ano de 1965 pelo artigo 10.º da Lei n.º 2124, de 19 de Dezembro -/
theorem Spent_19243 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46394/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa de Obras da Santa Casa da Misericórdia de Lisboa despender com pagamentos relativos a obras excutadas, por virtude do contrato, mais de 150 -/
theorem Spent_19244 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46395/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa de Obras da Santa Casa da Misericórdia de Lisboa despender, com pagamentos relativos às obras executadas, por virtude do contrato, mais de  -/
theorem Spent_19245 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46396/1965 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Comissão Administrativa de Obras da Santa Casa da Misericórdia de Lisboa despender, com pagamentos relativos às obras executadas, por virtude do contrato, mais de  -/
theorem Spent_19246 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings