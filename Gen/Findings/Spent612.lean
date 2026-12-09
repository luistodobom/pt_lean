import PtLaw.Basic
import Gen.Acts.S612
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 159/1996 art. 4 (decreto): O horário rígido a que se refere o artigo 12.º do Decreto-Lei n.º 187/88, de 27 de Maio, é, nos anos de 1996 a 1999, o que consta dos anexos A e B ao presente diploma, que dele fazem parte integrante, consoante se trate  -/
theorem Spent_21321 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings