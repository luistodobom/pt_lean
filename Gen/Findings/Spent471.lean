import PtLaw.Basic
import Gen.Acts.S471
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 23/1985/M art. 1 (decreto): a) Até 31 de Dezembro de 1986 e até 31 de Dezembro de 1989, os contemplados na alínea a) do artigo 1.º, respectivamente; b) Até 31 de Dezembro de 1991, o contemplado na alínea b) do artigo 1.º -/
theorem Spent_20824 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 516/1985 art. 13 (decreto): 1 - A organização do mercado prevista neste diploma é aplicável até ao final da primeira etapa do período transitório. 2 - Os produtos a que se referem as posições pautais constantes do artigo 1.º deste diploma são supri -/
theorem Spent_20825 : dateBefore 1 3 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 524/1985 art. 2 (decreto): 2 - Exceptua-se do disposto no n.º 1 a importação dos produtos a que se refere o artigo 235.º do Acto de Adesão, salvo se ficarem sujeitos ao mecanismo complementar aplicável às trocas, referido no artigo 249.º do mesmo  -/
theorem Spent_20826 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 20/1985/A art. 7 (decreto): 1 - Os fundos permanentes a constituir no ano de 1986 ficam dispensados da autorização do Secretário Regional das Finanças, desde que, em relação ao ano transacto, o responsável pelo fundo seja o mesmo e a importância em -/
theorem Spent_20827 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings