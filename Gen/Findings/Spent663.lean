import PtLaw.Basic
import Gen.Acts.S663
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 70-A/2000 art. 21 (decreto): A assunção de encargos durante o ano de 2000, nos termos do artigo 93.º da Lei n.º 3-B/2000, de 4 de Abril, depende de autorização do Ministro da Defesa Nacional. -/
theorem Spent_21485 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 70-A/2000 art. 31 (decreto): As despesas com a aquisição ou locação, sob qualquer regime, instalação e operacionalização de bens e serviços relativos às actividades da comissão executiva para as comemorações do 25 de Abril de 1974, criada pela resol -/
theorem Spent_21486 : dateBefore 25 4 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 70-A/2000 art. 47 (decreto): É prorrogado, a título excepcional, até 31 de Dezembro de 2000 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decr -/
theorem Spent_21487 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings