import PtLaw.Basic
import Gen.Acts.S216
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 30/1970 art. 2 (decreto): São autorizados os corpos administrativos e os conselhos de administração dos serviços municipalizados a actualizar, com efeitos a partir de 1 de Janeiro de 1970, as remunerações do pessoal assalariado dos quadros, bem c -/
theorem Spent_19810 : dateBefore 1 1 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 32/1970 art. 28 (decreto): 1. A competência atribuída à Direcção-Geral de Economia pelo Decreto-Lei n.º 47743, de 2 de Junho de 1967, na parte abrangida pela conferida por este diploma à Inspecção-Geral de Minas, transitará para esta à medida que  -/
theorem Spent_19811 : dateBefore 2 6 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 57/1970 art. 1 (decreto): É mantido em vigor, no ano de 1970, o imposto extraordinário para a defesa de Angola, o qual se regerá pelas normas dos Decretos n.os 48272, 48444 e 48922, respectivamente, de 11 de Março e 21 de Junho de 1968 e de 22 de -/
theorem Spent_19812 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings