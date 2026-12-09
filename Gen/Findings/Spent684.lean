import PtLaw.Basic
import Gen.Acts.S684
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 283/2001 art. 1 (decreto): É prorrogado até 31 de Dezembro de 2002 o período de funcionamento em regime de instalação do Instituto Politécnico do Cávado e do Ave, criado pelo Decreto-Lei n.º 304/94, de 19 de Dezembro. -/
theorem Spent_21576 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- LO 5/2001 art. 17 (decreto): A primeira revisão da Lei de Programação Militar deve ocorrer no ano de 2002, devendo produzir os seus efeitos a partir do ano de 2003. -/
theorem Spent_21577 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings