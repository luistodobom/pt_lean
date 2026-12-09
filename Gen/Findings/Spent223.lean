import PtLaw.Basic
import Gen.Acts.S223
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 389/1970 art. 5 (decreto): 1. Os alunos que em cada ano civil terminem os cursos a que se refere o presente decreto-lei são ordenados pela classificação final obtida e colocados à esquerda dos alferes pilotos aviadores oriundos dos cursos de cadet -/
theorem Spent_19832 : dateBefore 19 8 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 409/1970 art. 33 (decreto): Para suportar, no ano de 1970, os encargos com a execução do presente diploma, além das despesas já orçamentadas para encargos resultantes da mecanização, será aberto crédito especial, com cobertura em anulação a efectua -/
theorem Spent_19834 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 419/1970 art. único (decreto): Com observância do limite total de 827500000$00 fixado no Decreto-Lei n.º 47381, de 15 de Dezembro de 1966, e no Decreto n.º 48452, de 25 de Junho de 1968, pode o escalonamento de pagamentos nos anos de 1970 a 1974, esta -/
theorem Spent_19835 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 426/1970 art. único (decreto): Nos termos do n.º 2 do artigo 1.º do Decreto-Lei n.º 49414, de 24 de Novembro de 1969, é fixada em 300000 contos a importância das obrigações a emitir, no ano de 1970, pelo governador-geral de Moçambique ao abrigo do n.º -/
theorem Spent_19836 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings