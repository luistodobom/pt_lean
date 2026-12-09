import PtLaw.Basic
import Gen.Acts.S958
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 18/2023 art. 9 (decreto): 1 - As condições de elegibilidade do presente regime são aferidas à data de início da pensão nos termos gerais do regime de segurança social aplicável, sendo a pensão devida a partir desta data, sem prejuízo do disposto  -/
theorem Spent_22737 : dateBefore 31 3 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 8/2023/M art. 14 (decreto): 1 - Os fundos de maneio podem ser constituídos por um valor a definir pelos órgãos dirigentes dos serviços e organismos que tenham autorização para aprovar a respetiva despesa, até ao limite máximo de um duodécimo da res -/
theorem Spent_22738 : dateBefore 28 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 10/2023/A art. 12 (decreto): 1 - Em casos de reconhecida necessidade, os serviços e organismos da administração pública regional, sob proposta do responsável máximo do serviço e mediante despacho do membro do Governo Regional da tutela, podem consti -/
theorem Spent_22739 : dateBefore 27 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings