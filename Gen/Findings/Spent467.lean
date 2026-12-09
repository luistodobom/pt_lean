import PtLaw.Basic
import Gen.Acts.S467
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 387/1985 art. 1 (decreto): 1 - As dívidas da CP - Caminhos de Ferro Portugueses, E. P., adiante designada por CP, ao Estado e demais entidades do sector público referidas no presente diploma contraídas até 31 de Dezembro de 1984 são consolidadas e -/
theorem Spent_20819 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 387/1985 art. 2 (decreto): As dívidas da CP previstas no artigo 1.º a empresas públicas não financeiras resultantes de facturação ou de encargos, até 31 de Dezembro de 1984, com reformas de letras aceites da CP são consolidadas e amortizado o débi -/
theorem Spent_20820 : dateBefore 30 6 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings