import PtLaw.Basic
import Gen.Acts.S219
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 184/1970 art. único (decreto): § único. Os lugares deixados vagos nos quadros de origem por este pessoal poderão ser preenchidos, até terminar o impedimento dos titulares respectivos, por funcionários de nomeação provisória ou interina que possuam idê -/
theorem Spent_19819 : dateBefore 29 4 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 194/1970 art. 43 (decreto): Os artigos 36.º a 40.º serão alterados de acordo com as disposições da legislação que, até 31 de Dezembro de 1970, vier a ser publicada em substituição dos Decretos n.os 41356 e 41357, de 11 de Novembro de 1957, desde qu -/
theorem Spent_19820 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 228/1970 art. 8 (decreto): 1. Constituem encargos do Fundo os resultantes do exercício das atribuições referidas no artigo 2.º deste diploma e ainda as despesas com o funcionamento da Inspecção-Geral de Minas e dos grupos de trabalho, brigadas e m -/
theorem Spent_19821 : dateBefore 17 1 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 232/1970 art. 2 (decreto): 1. Os encargos resultantes da execução deste diploma serão satisfeitos no ano de 1971 pela verba do Orçamento Geral do Estado "Encargos Gerais da Nação - Forças militares extraordinárias no ultramar», de forma que não ex -/
theorem Spent_19822 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings