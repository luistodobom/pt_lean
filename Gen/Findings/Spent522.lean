import PtLaw.Basic
import Gen.Acts.S522
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 268/1989 art. 1 (decreto): 1 - A título excepcional e até 31 de Dezembro de 1989, pode o Ministro da Agricultura, Pescas e Alimentação, por despacho e com vista a assegurar o cumprimento dos compromissos do Ministério, no âmbito das Comunidades Eu -/
theorem Spent_20953 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 36/1989 art. 3 (decreto): 1 - As duas Partes promoverão conjuntamente programas anuais ou plurianuais, os quais deverão ser negociados até 15 de Novembro do ano anterior ao da sua execução. 2 - Para os anos de 1988-1989 o programa a executar no q -/
theorem Spent_20954 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 283/1989 art. 32 (decreto): 1 - É prorrogado até 30 de Setembro de 1989 o prazo previsto no n.º 1 do artigo 33.º do Decreto Regulamentar n.º 70/83, de 20 de Julho, na redacção que lhe foi introduzida pelo Decreto Regulamentar n.º 25/88, de 17 de Ju -/
theorem Spent_20955 : dateBefore 30 9 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings