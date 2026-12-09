import PtLaw.Basic
import Gen.Acts.S433
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 29/1983/A art. 8 (decreto): 1 - Os fundos permanentes a constituir no ano de 1983 ficam dispensados da autorização do Secretário Regional das Finanças, desde que, em relação ao ano transacto, o responsável pelo fundo seja o mesmo e a importância em -/
theorem Spent_20696 : dateBefore 31 12 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 332/1983 art. 6 (decreto): 2 - Os encargos relativos ao Instituto Superior de Artes Plásticas da Madeira e à Escola Superior de Educação da Madeira, e outros até agora suportados pelo Ministério da Educação, continuarão a ser satisfeitos até ao fi -/
theorem Spent_20697 : dateBefore 23 6 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 64/1983 art. 48 (decreto): O pessoal do Instituto continuará a beneficiar da assistência do Hospital de Egas Moniz e da assistência prevista no artigo 305.º do Estatuto aprovado pelo Decreto n.º 46982, de 27 de Abril de 1965, nas condições em que  -/
theorem Spent_20698 : dateBefore 27 4 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto do Governo 64/1983 art. 48 (decreto): O pessoal do Instituto continuará a beneficiar da assistência do Hospital de Egas Moniz e da assistência prevista no artigo 305.º do Estatuto aprovado pelo Decreto n.º 46982, de 27 de Abril de 1965, nas condições em que  -/
theorem Spent_20699 : dateBefore 27 4 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings