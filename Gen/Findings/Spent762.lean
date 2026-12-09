import PtLaw.Basic
import Gen.Acts.S762
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 25/2008 art. 1 (decreto): É prorrogada até 31 de Dezembro de 2008 a vigência do regime excepcional de contratação pública de empreitadas de obras públicas e de aquisição ou locação, em qualquer das suas modalidades, de bens ou serviços destinados -/
theorem Spent_21825 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 33/2008 art. 4 (decreto): Os produtos colocados no mercado ou rotulados antes de 15 de Agosto de 2008 que não cumpram os requisitos estabelecidos no presente decreto-lei podem ser comercializados até ao esgotamento das suas existências. -/
theorem Spent_21826 : dateBefore 15 8 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings