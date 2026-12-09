import PtLaw.Basic
import Gen.Acts.S570
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 182/1993 art. 4 (decreto): 1 - A CAE - Rev. 2 será adoptada a nível nacional, de acordo com o programa geral de aplicação, a aprovar pelo CSE até 31 de Outubro de 1993. 2 - O INE promoverá a divulgação da CAE - Rev. 2 e do respectivo programa de a -/
theorem Spent_21137 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 182/1993 art. 5 (decreto): 1 - O INE submeterá ao CSE, até 31 de Julho de 1993, as tabelas de correspondência entre a CAE - Rev. 1/73 e a CAE - Rev. 2. 2 - O INE assegurará ainda a disponibilização de tabelas de equivalência entre a CAE - Rev. 2 e -/
theorem Spent_21138 : dateBefore 31 7 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings