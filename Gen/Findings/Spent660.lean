import PtLaw.Basic
import Gen.Acts.S660
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 176-A/1999 art. 8 (decreto): 1 - O cidadão português residente em Macau que transfira a sua residência para Portugal beneficia da isenção de imposto automóvel na introdução no consumo de um automóvel ligeiro nas condições previstas para os cidadãos  -/
theorem Spent_21476 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 1-A/2000 art. 1 (decreto): O artigo 31.º do Decreto-Lei n.º 349/98, de 11 de Novembro, com as alterações introduzidas pelo Decreto-Lei n.º 137-B/99, de 22 de Abril, passa a ter a seguinte redacção: «Artigo 31.º [...] 1 - Até 31 de Dezembro de 2000 -/
theorem Spent_21477 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 4-A/2000/M art. 33 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2001 que digam respeito a cobranças efectuadas em 2000 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2000. -/
theorem Spent_21478 : dateBefore 31 3 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings