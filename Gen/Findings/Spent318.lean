import PtLaw.Basic
import Gen.Acts.S318
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 769-B/1976 art. 10 (decreto): A análise dos planos de estudo e dos programas de cada curso deverá estar concluída até 31 de Janeiro de 1977, devendo as comissões ora criadas apresentar os respectivos relatórios, pareceres e conclusões até 28 de Fever -/
theorem Spent_20314 : dateBefore 28 2 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 769-B/1976 art. 12 (decreto): O MEIC tomará as necessárias providências para que sejam estabelecidos os regimes de adaptação, transição e equivalência aos novos planos de estudo, ouvidos os conselhos científicos e pedagógicos das escolas, até 31 de J -/
theorem Spent_20315 : dateBefore 31 7 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings