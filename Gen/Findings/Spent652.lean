import PtLaw.Basic
import Gen.Acts.S652
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RCM 79/1999 art. 1 (decreto): São objectivos do presente regulamento: 1) Alterar durante a sua vigência as disposições do Plano Geral de Urbanização das Caldas da Rainha, aprovado em 9 de Março de 1953, e publicado no Diário da República de 6 de Outu -/
theorem Spent_21459 : dateBefore 6 10 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/1999/M art. 12 (decreto): No ano de 1999 a aquisição, a permuta e a locação financeira, bem como o aluguer por prazo superior a 60 dias, de veículos com motor destinados ao transporte de pessoas e bens, incluindo ambulâncias, pelos serviços da ad -/
theorem Spent_21460 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings