import PtLaw.Basic
import Gen.Acts.S608
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 41/1996 art. 11 (decreto): Os júris criados para apreciação das candidaturas, nos termos do artigo 36.º do Decreto-Lei n.º 139-A/90, de 28 de Abril, e regulamentação complementar, são extintos à medida que cessar a actividade para que foram consti -/
theorem Spent_21309 : dateBefore 30 6 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45/1996 art. único (decreto): 1 - O regime de instalação das administrações regionais de saúde, a que se refere o n.º 1 do artigo 29.º do Decreto-Lei n.º 335/93, de 29 de Setembro, é prorrogado até 31 de Dezembro de 1996. 2 - O disposto no número ant -/
theorem Spent_21310 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 47/1996 art. 4 (decreto): 1 - Os pedidos de empréstimo são apresentados às instituições referidas no artigo anterior até 30 de Junho de 1996. 2 - O prazo para a contratação dos empréstimos termina em 31 de Agosto de 1996. -/
theorem Spent_21311 : dateBefore 31 8 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings