import PtLaw.Basic
import Gen.Acts.S939
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 16/2021/A art. 1 (decreto): Os períodos de transição a que se referem os n.os 1 e 2 do artigo 10.º da Lei n.º 76/2019, de 2 de setembro, são prorrogados até 31 de dezembro de 2021, para os prestadores de serviços respetivos que operam na Região Aut -/
theorem Spent_22596 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 128/2021 art. 5 (decreto): A produção de efeitos da Portaria n.º 294-A/2020, de 18 de dezembro, é prorrogada até ao dia 31 de dezembro de 2021. -/
theorem Spent_22597 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 10-A/2021/A art. 12 (decreto): 1 - Em casos de reconhecida necessidade, os serviços e organismos da administração pública regional, sob proposta do responsável máximo do serviço e mediante despacho do membro do Governo Regional da tutela, podem consti -/
theorem Spent_22598 : dateBefore 27 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings