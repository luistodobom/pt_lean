import PtLaw.Basic
import Gen.Acts.S895
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 188/2017 art. 7 (decreto): 1 - O disposto na presente portaria aplica-se aos processos a que se refere a alínea a) do artigo 1.º: a) A partir da data da sua entrada em vigor, relativamente aos atos processuais dos magistrados do Ministério Público -/
theorem Spent_22350 : dateBefore 30 6 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 4/2017/A art. 10 (decreto): 1 - Em casos de reconhecida necessidade, os serviços e organismos da administração pública regional, sob proposta do responsável máximo do serviço e mediante despacho do membro do Governo Regional da tutela, poderão cons -/
theorem Spent_22351 : dateBefore 30 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 195/2017 art. 1 (decreto): No ano de 2017, o período crítico no âmbito do Sistema de Defesa da Floresta contra Incêndios, vigora de 22 de junho a 30 de setembro, e nele devem ser asseguradas medidas especiais de prevenção contra incêndios floresta -/
theorem Spent_22352 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings