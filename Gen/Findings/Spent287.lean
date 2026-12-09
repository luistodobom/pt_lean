import PtLaw.Basic
import Gen.Acts.S287
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 135-A/1975 art. 3 (decreto): 2. Até à publicação da legislação a que se refere o número anterior, serão nomeados pelo Primeiro-Ministro, ouvido o Ministro das Finanças, delegados do Governo para as companhias mencionadas na alínea a) do artigo 1.º,  -/
theorem Spent_20184 : dateBefore 29 10 1956 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 149/1975 art. 3 (decreto): A título excepcional, serão providos no lugar de terceiro-oficial e auxiliar técnico os actuais escriturários-dactilógrafos de 1.ª classe do quadro e além do quadro que, independentemente da idade e da habilitação, conte -/
theorem Spent_20185 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 158/1975 art. único (decreto): Consideram-se regularizados os contratos dos regentes dos cursos do ensino primário supletivo para adultos, bem como os respectivos abonos, efectuados durante o ano escolar de 1973-1974, ao abrigo do n.º 4 do artigo 10.º -/
theorem Spent_20187 : dateBefore 17 3 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 166/1975 art. 17 (decreto): 1. As importâncias destinadas ao Fundo Especial de Transportes Terrestres para fins de segurança rodoviária serão pagas em termos idênticos aos que se prevêm no n.º 1 do artigo 14.º do presente regulamento. 2. As importâ -/
theorem Spent_20188 : dateBefore 18 3 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings