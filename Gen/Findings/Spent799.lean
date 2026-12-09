import PtLaw.Basic
import Gen.Acts.S799
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 283/2010 art. 1 (decreto): O artigo 1.º da Portaria n.º 1016-A/2008, de 8 de Setembro, alterada pelas Portarias n.os 1551/2008, de 31 de Dezembro, 668/2009, de 19 de Junho, 1047/2009, de 15 de Setembro, e 1460-D/2009, de 31 de Dezembro, passa a te -/
theorem Spent_21965 : dateBefore 1 4 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2/2010/M art. 13 (decreto): 1 - No ano de 2010, a aquisição, a permuta e a locação financeira, bem como o aluguer de veículos com motor destinados ao transporte de pessoas e bens ou outros fins incluindo ambulâncias, pelos serviços da administração -/
theorem Spent_21966 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 299/2010 art. 1 (decreto): É concedida, a título excepcional, para o ano de 2010, uma extensão do período de produção de efeitos do seguro de colheitas para a cultura de tomate para indústria, até 15 de Outubro de 2010. -/
theorem Spent_21967 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings