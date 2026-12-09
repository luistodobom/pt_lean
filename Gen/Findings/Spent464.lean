import PtLaw.Basic
import Gen.Acts.S464
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 320/1985 art. 148 (decreto): 1 - Os candidatos que já comprovaram ter iniciado e cessado a prática de serviço antes de 29 de Janeiro de 1979 são admitidos, até 31 de Dezembro de 1985 e mesmo que só possuidores da habilitação do ciclo preparatório do -/
theorem Spent_20800 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 22/1985 art. 3 (decreto): 1 - O Governo fica ainda autorizado a isentar o Kreditanstalt für Wiederaufbau, de Francoforte do Meno, de todos os impostos e demais encargos a que possa estar sujeito em Portugal por ocasião ou durante a execução dos c -/
theorem Spent_20801 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 326/1985 art. 7 (decreto): 1 - Até 31 de Dezembro de 1992 os investimentos directos a efectuar na Comunidade por residentes em território nacional continuam sujeitos ao regime de autorização especial e prévia, a conceder discricionariamente. 2 - A -/
theorem Spent_20802 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 31/1985 art. 24 (decreto): O presente Acordo entrará em vigor em 1 de Janeiro de 1981 para os governos (ver nota 1) que o tenham aceite ou que a ele tenham aderido até esta data. Para outro qualquer governo, o Acordo entrará em vigor no trigésimo  -/
theorem Spent_20803 : dateBefore 1 1 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto do Governo 31/1985 art. 24 (decreto): O presente Acordo entrará em vigor em 1 de Janeiro de 1981 para os governos (ver nota 1) que o tenham aceite ou que a ele tenham aderido até esta data. Para outro qualquer governo, o Acordo entrará em vigor no trigésimo  -/
theorem Spent_20804 : dateBefore 1 1 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings