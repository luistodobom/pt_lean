import PtLaw.Basic
import Gen.Acts.S903
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 3/2018/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, os serviços e organismos da administração pública regional, sob proposta do responsável máximo do serviço e mediante despacho do membro do Governo Regional da tutela, poderão cons -/
theorem Spent_22393 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 5/2018 art. 2 (decreto): O prazo previsto no artigo 4.º da Lei n.º 109-A/2017, de 14 de dezembro, para o mandato da Comissão Técnica Independente para a análise dos incêndios que ocorreram entre 14 e 16 de outubro de 2017 em Portugal continental -/
theorem Spent_22394 : dateBefore 19 3 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings