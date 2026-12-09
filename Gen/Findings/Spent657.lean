import PtLaw.Basic
import Gen.Acts.S657
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47/1999 art. 12 (decreto): 1 - A atribuição do Prémio Luís de Camões reger-se-á pela primeira vez de acordo com as disposições deste Protocolo no ano de 2000, desde que concluídas as formalidades referidas no artigo 10.º, realizando-se em Portugal -/
theorem Spent_21469 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 467/1999 art. 2 (decreto): 1 - Os trabalhadores a que se refere o artigo anterior podem requerer a aposentação, sem necessidade de submissão a junta médica, desde que satisfaçam uma das seguintes condições: a) 30 ou mais anos de serviço, independe -/
theorem Spent_21470 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings