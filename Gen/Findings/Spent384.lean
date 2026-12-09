import PtLaw.Basic
import Gen.Acts.S384
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 258/1980 art. 3 (decreto): 1 - Até à publicação do estatuto do pessoal docente dos ensinos básico e secundário, às nomeações do pessoal docente dos quadros das escolas secundárias aplica-se o disposto, sobre a matéria, no Decreto n.º 37029, de 25  -/
theorem Spent_20537 : dateBefore 9 9 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 60/1980 art. 9 (decreto): 1 - A presente Convenção permanecerá em vigor durante o período de quatro anos, podendo ser, entretanto, modificada a pedido de uma das Partes interessadas, desde que obtido o acordo da outra Parte. 2 - Salvo denúncia de -/
theorem Spent_20538 : dateBefore 31 3 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 264/1980 art. 19 (decreto): Os encargos resultantes da execução do presente diploma durante o ano de 1980 serão satisfeitos por conta das disponibilidades ou dos reforços necessários das dotações orçamentais atribuídas às Universidades e estabeleci -/
theorem Spent_20539 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings