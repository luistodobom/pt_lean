import PtLaw.Basic
import Gen.Acts.S595
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 232/1995 art. 72 (decreto): As candidaturas apresentadas nos termos do artigo anterior são objecto de análise e deliberação pela unidade regional de gestão competente, até final dos meses de Maio, Setembro e Janeiro, respectivamente, tendo em conta -/
theorem Spent_21261 : dateBefore 8 2 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 55/1995 art. 108 (decreto): 1 - Mantém-se em vigor o regime previsto no artigo 158.º do Regulamento do Ministério dos Negócios Estrangeiros, aprovado pelo Decreto n.º 47478, de 31 de Dezembro de 1966, com a redacção dada pelo Decreto n.º 433/72, de -/
theorem Spent_21262 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 17/1995 art. 10 (decreto): Antes do final do ano de 1999, a Comissão apresentará um relatório sobre o funcionamento do sistema instituído pela presente decisão, incluindo uma nova análise da correcção dos desequilíbrios orçamentais concedida ao Re -/
theorem Spent_21263 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings