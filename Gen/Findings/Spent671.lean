import PtLaw.Basic
import Gen.Acts.S671
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 30-A/2000 art. 4 (decreto): A suspensão da vigência do Decreto-Lei n.º 555/99, de 16 de Dezembro, prevista no n.º 1 do artigo 1.º da Lei n.º 13/2000, de 20 de Julho, é prorrogada até à entrada em vigor do decreto-lei a emitir ao abrigo da presente  -/
theorem Spent_21525 : dateBefore 19 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 30-G/2000 art. 19 (decreto): 1 - Tendo em conta a avaliação dos progressos verificados no combate à evasão fiscal, o Governo submeterá à Assembleia da República, em 2003, uma proposta que aperfeiçoe e desenvolva as disposições de salvaguarda do míni -/
theorem Spent_21526 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 30-G/2000 art. 20 (decreto): 1 - Para os períodos de tributação iniciados a partir de 1 de Janeiro de 2002, a taxa do IRC é de 30%. 2 - Tendo em conta a avaliação dos resultados alcançados pela reforma da tributação do rendimento das pessoas colecti -/
theorem Spent_21527 : dateBefore 1 1 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 30-C/2000 art. 10 (decreto): 1 - O montante global da participação dos municípios nos impostos do Estado é fixado em 372,8 milhões de contos, sendo o montante a atribuir a cada município o que consta do mapa X em anexo. 2 - O montante global do Fund -/
theorem Spent_21528 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 332-A/2000 art. 8 (decreto): 1 - Até 31 de Março de 2001, data em que entrará em vigor o modelo de passaporte temporário a que se refere o artigo 2.º do presente decreto-lei, nos casos contemplados no n.º 2 do artigo 4.º do presente diploma legal, p -/
theorem Spent_21529 : dateBefore 31 3 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings