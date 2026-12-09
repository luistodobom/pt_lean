import PtLaw.Basic
import Gen.Acts.S299
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 656/1975 art. 2 (decreto): Os indivíduos que se tenham constituído em situação de deserção até ao dia 9 de Outubro de 1974 (ou data posterior, se vier a ser decretada nova amnistia) ficarão sujeitos, consoante os casos, a uma das seguintes medidas -/
theorem Spent_20233 : dateBefore 9 10 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 663/1975 art. único (decreto): É autorizada a liquidação, pelos serviços competentes do Ministério da Educação e Investigação Científica, dos encargos referentes a subsídios por frequência de cursos de aperfeiçoamento para a regência do ciclo compleme -/
theorem Spent_20234 : dateBefore 11 11 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 692/1975 art. único (decreto): 6.º - 1. ... ... e) K(índice 5) = 0,8, para contratos celebrados até 31 de Dezembro de 1976; = 1,0, para contratos posteriores; 2. ... ... e) K(índice 5) = 0,8, para contratos celebrados durante a 1.ª fase dos investimen -/
theorem Spent_20235 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 670-B/1975 art. 1 (decreto): São encerrados todos os bancos, casas bancárias e demais instituições de crédito e suspensas as suas actividades a partir de 26 de Novembro de 1975, inclusive, e até data a definir por despacho do Chefe do Estado-Maior-G -/
theorem Spent_20236 : dateBefore 26 11 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 710/1975 art. 2 (decreto): Os quadros de pessoal do Corpo de Tropas Pára-Quedistas são os fixados nos mapas 1, 2, 3 e 4 anexos ao presente diploma, sendo a activação dos efectivos faseada durante os anos de 1976 a 1979, ambos inclusive, conforme o -/
theorem Spent_20237 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 675/1975 art. 19 (decreto): Os encargos resultantes da aplicação do presente diploma serão satisfeitos, no ano de 1975, pelas disponibilidades das verbas inscritas no orçamento do Ministério da Educação e Investigação Científica para o Instituto Na -/
theorem Spent_20238 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 698/1975 art. 8 (decreto): Durante o ano económico de 1975, todos os encargos resultantes da execução deste diploma que caberiam ao Ministério dos Assuntos Sociais serão suportados pelo Ministério da Educação e Investigação Científica, pela dotaçã -/
theorem Spent_20239 : dateBefore 25 11 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings