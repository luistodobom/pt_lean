import PtLaw.Basic
import Gen.Acts.S496
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 338/1987 art. 4 (decreto): 1 - A liquidação do Fundo será efectivada até 30 de Novembro de 1987 pela respectiva comissão directiva, em termos a definir na portaria a que se refere o artigo 2.º 2 - O saldo positivo eventualmente apurado na liquidaç -/
theorem Spent_20883 : dateBefore 30 11 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 59/1987 art. 40 (decreto): Até à definição da situação prevista no n.º 2 do artigo 38.º deste diploma o pessoal manterá a situação actualmente existente. Aníbal António Cavaco Silva - Eurico Silva Teixeira de Melo - Miguel José Ribeiro Cadilhe - L -/
theorem Spent_20884 : dateBefore 28 10 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings