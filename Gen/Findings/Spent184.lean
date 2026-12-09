import PtLaw.Basic
import Gen.Acts.S184
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47883/1967 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Junta Autónoma do Porto de Aveiro despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 1800000$00 no corrente ano e 1200000$00, -/
theorem Spent_19592 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47894/1967 art. 2 (decreto): Seja qual for o valor do fornecimento e montagem a realizar, não poderá a Direcção-Geral dos Edifícios Monumentos Nacionais despender, com pagamentos relativos ao que for executado por virtude do contrato, mais de 200000 -/
theorem Spent_19593 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47935/1967 art. 16 (decreto): O imposto do selo respeitante a licenças concedidas de harmonia com o preceituado nos regulamentos policiais dos distritos, os emolumentos cobrados nas secretarias dos governos civis e das administrações de bairro, nos t -/
theorem Spent_19595 : dateBefore 2 8 1927 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings