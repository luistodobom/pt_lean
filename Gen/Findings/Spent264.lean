import PtLaw.Basic
import Gen.Acts.S264
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 535/1973 art. 1 (decreto): A eleição dos Procuradores à Câmara Corporativa em representação dos municípios realizar-se-á no dia 30 de Outubro corrente e nos termos estabelecidos no Decreto n.º 29112, de 12 de Novembro de 1938, devendo as formalida -/
theorem Spent_20044 : dateBefore 12 11 1938 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 543/1973 art. 4 (decreto): A fim de satisfazer encargos respeitantes a anos anteriores, fica a 1.ª Repartição da Direcção-Geral da Contabilidade Pública autorizada a ordenar pagamentos até ao montante de 7862156$80, em conta da verba do capítulo 1 -/
theorem Spent_20045 : dateBefore 10 10 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 547/1973 art. 4 (decreto): 1. A eleição da Junta de Freguesia de Santo André realizar-se-á no dia que for designado pelo presidente da Câmara Municipal do Barreiro e serão eleitores os chefes de família da respectiva área inscritos nos recenseamen -/
theorem Spent_20046 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings