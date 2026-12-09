import PtLaw.Basic
import Gen.Acts.S518
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 14/1989/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional das Finanças e Planeamento, poderão ser constituídos fundos de maneio, em conta das dotaçõ -/
theorem Spent_20941 : dateBefore 31 1 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 136/1989 art. 1 (decreto): O prazo de utilização de recipientes reutilizáveis com rotulagem pirogravada, previsto no n.º 1 do artigo 33.º do Decreto-Lei n.º 89/84, de 23 de Março, com a redacção que lhe foi dada pelo artigo 2.º do Decreto-Lei n.º  -/
theorem Spent_20942 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 143-A/1989 art. 1 (decreto): Aos rendimentos da dívida pública interna emitida entre 1 de Janeiro de 1989 e a data da publicação do presente diploma aplica-se a taxa de tributação que resulta do n.º 5 do artigo 3.º da Lei n.º 8/89, de 22 de Abril, c -/
theorem Spent_20943 : dateBefore 1 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 155/1989 art. 7 (decreto): Até à entrada em funções do senado universitário, constituído nos termos dos estatutos da universidade, a criação, a alteração, extinção ou suspensão de cursos far-se-ão por portaria do Ministro da Educação, sob proposta -/
theorem Spent_20944 : dateBefore 2 5 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings