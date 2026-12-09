import PtLaw.Basic
import Gen.Acts.S417
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 344/1982 art. 27 (decreto): 2 - Até à publicação da portaria referida no artigo 20.º deste diploma, mantém-se em vigor a Portaria n.º 450/82, de 30 de Abril. Visto e aprovado em Conselho de Ministros de 8 de Julho de 1982. - Francisco José Pereira  -/
theorem Spent_20655 : dateBefore 20 8 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings