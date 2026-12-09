import PtLaw.Basic
import Gen.Acts.S717
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 56/2004 art. 3 (decreto): 1 - De cada uma das deslocações feitas ao abrigo dos artigos anteriores deverá ser elaborado relatório, no prazo de 15 dias, a remeter ao Presidente da Assembleia da República, para posterior publicação no Diário da Asse -/
theorem Spent_21685 : dateBefore 8 7 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 176/2004 art. 2 (decreto): É aditado o artigo 32.º-A ao Decreto-Lei n.º 120/2002, de 3 de Maio, com a seguinte redacção: "Artigo 32.º-A Até à entrada em vigor do Orçamento do Estado do ano de 2005 mantém-se a expressão orçamental da estrutura gove -/
theorem Spent_21686 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 181/2004 art. 3 (decreto): Até ao esgotamento das existências é permitida a comercialização dos produtos não conformes com o presente diploma que tiverem sido colocados no mercado ou rotulados antes de 1 de Novembro de 2004. -/
theorem Spent_21687 : dateBefore 1 11 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 187/2004 art. 15 (decreto): 1 - O presente diploma não se aplica ao sémen colhido e tratado num Estado membro antes de 1 de Janeiro de 1990. 2 - Até à entrada em vigor das decisões aprovadas em aplicação dos artigos 10.º, 11.º e 12.º não se aplicam -/
theorem Spent_21688 : dateBefore 1 1 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings