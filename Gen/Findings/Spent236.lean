import PtLaw.Basic
import Gen.Acts.S236
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 366/1971 art. 65 (decreto): A presente Convenção, da qual os Anexos fazem parte integrante, fica aberta até 30 de Abril de 1970 à assinatura dos Estados contratantes e dos que foram convidados a fazer-se representar na Conferência ordinária da revi -/
theorem Spent_19894 : dateBefore 30 4 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 366/1971 art. 60 (anexo7): A presente Convenção, da qual os Anexos fazem parte integrante, fica aberta até 30 de Abril de 1970 à assinatura dos Estados contratantes e dos que foram convidados a fazer-se representar na conferência ordinária de revi -/
theorem Spent_19895 : dateBefore 30 4 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 377/1971 art. 212 (decreto): Os oficiais da Armada que tenham ingressado no quadro de pilotos aviadores, nos termos do artigo 1.º do Decreto n.º 42317, de 16 de Junho de 1959, mantêm-se adidos àquele quadro até à promoção a brigadeiro ou a major, co -/
theorem Spent_19896 : dateBefore 16 6 1959 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings