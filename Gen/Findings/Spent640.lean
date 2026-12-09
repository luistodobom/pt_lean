import PtLaw.Basic
import Gen.Acts.S640
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 320/1998 art. 4 (decreto): São derrogadas, durante a vigência do presente diploma, as normas dos artigos 119.º, 122.º, n.º 1, alínea b), e 133.º da Lei Orgânica da PSP, aprovada pelo Decreto-Lei n.º 321/94, de 29 de Dezembro, bem como da Portaria  -/
theorem Spent_21421 : dateBefore 16 10 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 328/1998 art. único (decreto): «Artigo 6.º [...] O disposto no presente diploma vigora até 31 de Dezembro de 2000.» Visto e aprovado em Conselho de Ministros de 24 de Setembro de 1998. - José Veiga Simão - António Luciano Pacheco de Sousa Franco - Jor -/
theorem Spent_21422 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 330-A/1998 art. 3 (decreto): É permitida a colocação no mercado até 31 de Dezembro de 2000 de substâncias cujo rótulo ostente a menção «Número CEE» e a menção «Rotulagem CEE». -/
theorem Spent_21423 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings