import PtLaw.Basic
import Gen.Acts.S003
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 22/2010/A art. 54 (decreto): 1 - O disposto no artigo anterior não prejudica a aplicação dos diplomas ora revogados aos contratos celebrados na sua vigência.2 - Os artigos 22.º e 31.º do presente diploma entrarão em vigor em 1 de Janeiro de 2011.3 -/
theorem Spent_17449 : dateBefore 1 1 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 14/2010/M art. 15 (corpo): 1 - Ficam suspensas, até 31 de Dezembro de 2010, as reorganizações de serviços públicos da administração pública regional, com excepção daquelas de que resulte comprovadamente diminuição da despesa.2 - A criação de serv -/
theorem Spent_17450 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings