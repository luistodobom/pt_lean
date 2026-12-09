import PtLaw.Basic
import Gen.Acts.S611
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 122/1996 art. 1 (decreto): É criada uma linha de crédito especial até ao montante global máximo de 2000 milhões de escudos, com o objectivo de minimizar os prejuízos sofridos pelas empresas agro-pecuárias, por efeito das condições climáticas anorm -/
theorem Spent_21319 : dateBefore 31 1 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 129/1996 art. 1 (decreto): 1 - É suspensa, até 31 de Dezembro de 1996, a vigência do Decreto-Lei n.º 232/95, de 12 de Setembro. 2 - É repristinada a Portaria n.º 637/80, de 16 de Setembro, com as alterações subsequentes. -/
theorem Spent_21320 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings