import PtLaw.Basic
import Gen.Acts.S790
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1154/2009 art. 1 (decreto): É alterado o artigo 3.º, que passa a ter a seguinte redacção: "Artigo 3.º [...] Sem prejuízo do disposto no n.º 2 do artigo 11.º e na segunda parte do artigo 12.º da Portaria n.º 1144/2008, de 10 de Outubro, para as camp -/
theorem Spent_21929 : dateBefore 15 1 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 93/2009 art. 3 (anexo2): O montante referido no artigo 2.º será disponibilizado a partir da data de entrada em vigor do Acordo sobre a Participação da República da Bulgária e da Roménia no Espaço Económico Europeu ou a partir da data de entrada  -/
theorem Spent_21930 : dateBefore 30 4 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 93/2009 art. 3 (anexo4): O montante referido no artigo 2.º será disponibilizado a partir da data de entrada em vigor do Acordo sobre a Participação da República da Bulgária e da Roménia no Espaço Económico Europeu ou a partir da data de entrada  -/
theorem Spent_21931 : dateBefore 30 4 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings