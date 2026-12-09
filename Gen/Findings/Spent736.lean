import PtLaw.Basic
import Gen.Acts.S736
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 127/2006 art. 1 (decreto): O artigo 6.º do Decreto-Lei n.º 270/2002, de 2 de Dezembro, passa a ter a seguinte redacção: "Artigo 6.º [...] 1 - ... 2 - O preço de referência de cada grupo homogéneo será majorado em 20% para os utentes abrangidos pel -/
theorem Spent_21752 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 34/2006 art. 22 (decreto): Até à entrada em vigor do acto legislativo referido no n.º 1 do artigo 12.º, mantêm-se em vigor os artigos 3.º, 4.º, 5.º e 6.º do Decreto-Lei n.º 119/78, de 1 de Junho, bem como os respectivos anexos. Aprovada em 8 de Ju -/
theorem Spent_21753 : dateBefore 17 7 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings