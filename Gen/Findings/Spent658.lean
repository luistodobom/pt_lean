import PtLaw.Basic
import Gen.Acts.S658
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 483/1999 art. 1 (decreto): 1 - O presente diploma institui um regime de protecção social específico para os trabalhadores portuários beneficiários do regime geral de segurança social que tenham sido integrados no efectivo portuário nacional ao abr -/
theorem Spent_21471 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 483/1999 art. 2 (decreto): O regime de protecção social específico previsto neste diploma concretiza-se: a) Na possibilidade de os trabalhadores portuários com, pelo menos, 45 anos de idade completados até 31 de Dezembro de 1999 celebrarem com as  -/
theorem Spent_21472 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 489/1999 art. 1 (decreto): Ao pessoal do quadro dos serviços dos municípios e das freguesias que tenha sido admitido até ao dia 20 de Outubro de 1991 para lugares de ingresso ou de acesso ou promovido com violação de disposições legais geradora de -/
theorem Spent_21473 : dateBefore 20 10 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 28-B/1999/M art. 2 (decreto): As receitas depositadas nos cofres da Região até ao dia 31 de Janeiro de 2000 que digam respeito à adjudicação da concessão de exploração e manutenção, em regime de serviço público de exclusividade e de portagem sem cobr -/
theorem Spent_21474 : dateBefore 31 1 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings