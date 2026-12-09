import PtLaw.Basic
import Gen.Acts.S045
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 4/2015/A art. 42 (anexo): Até à entrada em vigor do Orçamento e Plano da Região para o ano de 2015, as dotações para investimento e os encargos com o funcionamento dos serviços objeto de modificação de enquadramento orgânico por força do presente -/
theorem Spent_17837 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 13/2015/M art. 12 (decreto): Até à entrada em vigor dos diplomas que aprovam a organização interna referida no artigo 5.º, mantêm-se em vigor a Portaria n.º 102/2012, de 6 de agosto, e o Despacho do Secretário Regional do Plano e Finanças, de 31 de  -/
theorem Spent_17838 : dateBefore 31 8 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 1/2019/A art. 9 (corpo): 1 - Em casos de reconhecida necessidade, os serviços e organismos da administração pública regional, sob proposta do responsável máximo do serviço e mediante despacho do membro do Governo Regional da tutela, poderão cons -/
theorem Spent_17839 : dateBefore 30 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings