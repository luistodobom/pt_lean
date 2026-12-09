import PtLaw.Basic
import Gen.Acts.S743
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 1/2007/A art. 6 (decreto): É suspensa até 31 de Dezembro de 2007 a possibilidade de destacamento, de requisição e de transferência de funcionários da administração central e autárquica do Estado para a administração regional, salvo despacho fundam -/
theorem Spent_21768 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1/2007/A art. 8 (decreto): Durante o 1.º trimestre do ano de 2007 serão implementados em todos os departamentos da administração pública regional os quadros regionais de ilha. CAPÍTULO IV Transferências e financiamento -/
theorem Spent_21769 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 111/2007 art. 9 (decreto): O Programa decorre até 30 de Setembro de 2007, devendo as acções ser realizadas até essa data. -/
theorem Spent_21770 : dateBefore 30 9 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/2007/M art. 13 (decreto): No ano de 2007, a aquisição, a permuta e a locação financeira, bem como o aluguer de veículos com motor destinados ao transporte de pessoas e bens ou outros fins, incluindo ambulâncias, pelos serviços da administração pú -/
theorem Spent_21772 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 29/2007 art. 1 (decreto): É prorrogado o âmbito de vigência do Decreto-Lei n.º 28/2006, de 15 de Fevereiro, até 31 de Dezembro de 2007. -/
theorem Spent_21773 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 206/2007 art. 1 (decreto): As regras sobre a determinação do vencimento de exercício dos conservadores, notários e oficiais dos registos e do notariado fixadas transitoriamente para o ano de 2002 pela Portaria n.º 1448/2001, de 22 de Dezembro, man -/
theorem Spent_21774 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings