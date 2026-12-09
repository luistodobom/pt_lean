import PtLaw.Basic
import Gen.Acts.S205
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48979/1969 art. 8 (decreto): 4. As concessionárias submeterão trienalmente à aprovação do Ministro do Ultramar, e pela primeira vez até um ano após a data da assinatura deste contrato, o programa de especialização do pessoal nacional que pretenderem -/
theorem Spent_19749 : dateBefore 30 9 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48984/1969 art. único (decreto): Para efeitos de organização da carreira médica hospitalar, os anos de 1969 e 1970 constituem período transitório, durante o qual o Ministro da Saúde e Assistência poderá fixar, em despacho, condições de ingresso no perío -/
theorem Spent_19750 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings