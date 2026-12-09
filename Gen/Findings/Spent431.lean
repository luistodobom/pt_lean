import PtLaw.Basic
import Gen.Acts.S431
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 39/1983 art. 4 (decreto): Nos contratos que envolvam pagamentos antecipados ao abrigo do disposto no presente diploma, se o fornecimento não for efectuado dentro do prazo referido no artigo 2.º, o fornecedor deve remunerar os capitais adiantados, -/
theorem Spent_20690 : dateBefore 26 5 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto do Governo 39/1983 art. 4 (decreto): Nos contratos que envolvam pagamentos antecipados ao abrigo do disposto no presente diploma, se o fornecimento não for efectuado dentro do prazo referido no artigo 2.º, o fornecedor deve remunerar os capitais adiantados, -/
theorem Spent_20691 : dateBefore 26 5 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 289/1983 art. 4 (decreto): 1 - O património do Orfanato-Escola de Santa Isabel, agora transmitido para a Santa Casa da Misericórdia de Lisboa, compreende também o prédio, sito na Rua do Lumiar, 16, em Lisboa, o qual lhe pertencia até agora, em vir -/
theorem Spent_20692 : dateBefore 1 10 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings