import PtLaw.Basic
import Gen.Acts.S249
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 347/1972 art. único (decreto): A importância das "Obrigações de fomento ultramarino, 6 por cento, 1969, III Plano de Fomento, 1968-1973», a emitir no ano de 1972 pelo Governador-Geral de Angola, fixada pelo Decreto n.º 155/72, de 10 de Maio, em 200000 -/
theorem Spent_19954 : dateBefore 31 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 384/1972 art. 3 (decreto): A fim de satisfazer encargos respeitantes ao ano económico de 1971, fica a 1.ª Repartição da Direcção-Geral da Contabilidade Pública autorizada a ordenar pagamentos até ao montante do reforço concedido no artigo 1.º Vist -/
theorem Spent_19956 : dateBefore 6 10 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings