import PtLaw.Basic
import Gen.Acts.S666
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 533-B/2000 art. 24 (decreto): 1 - As despesas realizadas no âmbito dos projectos referidos nos n.os 1 a 3 do artigo anterior são consideradas elegíveis a partir da data da respectiva apresentação. 2 - As despesas efectuadas entre 19 de Novembro de 19 -/
theorem Spent_21493 : dateBefore 19 11 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 533-B/2000 art. 25 (decreto): Podem candidatar-se às ajudas previstas neste Regulamento os jovens agricultores que tenham completado 40 anos no período compreendido entre 19 de Novembro de 1999 e a data de apresentação de candidatura, desde que a mes -/
theorem Spent_21494 : dateBefore 19 11 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 178/2000 art. 13 (decreto): 1 - Sempre que um feriado municipal ocorra em segunda-feira e em dia subsequente a feriado nacional, o serviço de turno é assegurado pelo tribunal normalmente competente, aplicando-se o disposto nos artigos 37.º a 40.º d -/
theorem Spent_21495 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 179/2000 art. 2 (decreto): A nomeação pelo Conselho Superior da Magistratura de magistrados, nos termos do regime do artigo 4.º da Lei n.º 3/2000, de 20 de Março, tem carácter excepcional e transitório, podendo efectuar-se até 15 de Setembro de 20 -/
theorem Spent_21496 : dateBefore 15 9 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings