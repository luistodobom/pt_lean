import PtLaw.Basic
import Gen.Acts.S440
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DN 29/1984 art. 25 (decreto): 1 - No ano de 1984, o valor referido no n.º 1 do artigo 2.º será publicado no prazo de 8 dias a contar da data da publicação do presente diploma no jornal oficial. 2 - No ano de 1984, o prazo para a apresentação dos pedi -/
theorem Spent_20728 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 7-A/1984/A art. 6 (decreto): 1 - Os presidentes dos conselhos directivos e das comissões instaladoras em exercício à data da publicação do presente diploma poderão optar por manter a remuneração prevista no Decreto Regulamentar Regional n.º 30/81/A, -/
theorem Spent_20729 : dateBefore 30 9 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 3/1984 art. 17 (decreto): 1 - A presente Convenção está aberta à assinatura de todos os Estados até 31 de Dezembro de 1980, na sede da Organização das Nações Unidas, em Nova Iorque. 2 - A presente Convenção será ratificada. Os instrumentos de rat -/
theorem Spent_20730 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings