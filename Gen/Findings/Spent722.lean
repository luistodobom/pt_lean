import PtLaw.Basic
import Gen.Acts.S722
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 29/2005 art. 1 (decreto): O período de vigência do regime remuneratório experimental dos médicos da carreira de clínica geral que exerçam funções nos centros de saúde do Serviço Nacional de Saúde é prorrogado até 31 de Dezembro de 2005. -/
theorem Spent_21700 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 33/2005 art. 4 (decreto): Os produtos colocados no mercado ou rotulados antes do dia 27 de Julho de 2005 que não cumpram os requisitos exigidos por este diploma podem ser comercializados até ao dia 27 de Janeiro de 2006. -/
theorem Spent_21701 : dateBefore 27 1 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1/2005/M art. 33 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2006 que digam respeito a cobranças efectuadas em 2005 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2005. -/
theorem Spent_21702 : dateBefore 31 3 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings