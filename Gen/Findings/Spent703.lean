import PtLaw.Basic
import Gen.Acts.S703
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 12/2003/M art. 1 (decreto): O artigo 5.º do Decreto Legislativo Regional n.º 14/99/M, de 24 de Abril, na redacção dada pelos Decretos Legislativos Regionais n.os 1/2001/M, de 14 de Fevereiro, e 5/2002/M, de 26 de Março, passa a ter a seguinte redac -/
theorem Spent_21646 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 130/2003 art. 7 (decreto): Para efeitos da opção prevista no artigo 3.º do regime especial para sujeitos passivos não estabelecidos na Comunidade que prestem serviços por via electrónica a não sujeitos passivos nela residentes, nos casos em que os -/
theorem Spent_21647 : dateBefore 1 7 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings