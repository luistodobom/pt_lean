import PtLaw.Basic
import Gen.Acts.S874
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 162/2015 art. 12 (decreto): São revogados: a) O Decreto-Lei n.º 20/96, de 19 de março, alterado pelo Decreto-Lei n.º 23/2000, de 2 de março, com exceção dos artigos 6.º a 11.º, e sem prejuízo da sua aplicação às campanhas executadas até dezembro de -/
theorem Spent_22224 : dateBefore 6 8 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 251-A/2015 art. 12 (decreto): A formação e certificação estabelecida na presente portaria deve ser integrada no Catálogo Nacional de Qualificações até 31 de dezembro de 2016. -/
theorem Spent_22225 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings