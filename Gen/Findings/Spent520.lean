import PtLaw.Basic
import Gen.Acts.S520
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 17/1989 art. 6 (decreto): 2 - Até 31 de Dezembro de 1989, os veículos já licenciados devem estar equipados com o dispositivo referido no artigo 1.º Presidência do Conselho de Ministros, 2 de Maio de 1989. Aníbal António Cavaco Silva - José Antóni -/
theorem Spent_20946 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 17/1989 art. 2 (decreto): 1 - ... 2 - ... 3 - O responsável máximo do serviço pode fixar uma duração semanal de trabalho inferior para o grupo de pessoal operário, e até ao limite fixado para o pessoal auxiliar, quando pertença a serviços com efe -/
theorem Spent_20947 : dateBefore 20 6 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings