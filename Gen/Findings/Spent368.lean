import PtLaw.Basic
import Gen.Acts.S368
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 48/1979 art. 1 (decreto): Podem ser legalizadas até ao final do ano de 1979, e a requerimento dos interessados, todas as vinhas plantadas no País, nomeadamente as das regiões demarcadas, desde que satisfaçam às seguintes condições: a) Estejam pla -/
theorem Spent_20499 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 48/1979 art. 4 (decreto): Os pedidos para concessão de autorização para novas plantações de vinha que deram entrada nas repartições competentes até 31 de Dezembro de 1978 consideram-se autorizados desde que obedeçam aos condicionalismos do artigo -/
theorem Spent_20500 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 387/1979 art. 35 (decreto): 1 - A primeira actualização das rendas dos contratos de arrendamento de habitações de natureza sumptuária existentes à data da entrada em vigor deste diploma será feita de acordo com coeficientes de actualização, a publi -/
theorem Spent_20501 : dateBefore 31 1 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 387/1979 art. 36 (decreto): 1 - A primeira actualização das rendas dos contratos de arrendamentos urbanos não habitacionais existentes à data da entrada em vigor do presente diploma será feita de acordo com coeficientes a publicar até 31 de Janeiro -/
theorem Spent_20502 : dateBefore 31 1 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings