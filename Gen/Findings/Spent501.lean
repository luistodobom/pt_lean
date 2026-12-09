import PtLaw.Basic
import Gen.Acts.S501
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 67/1988 art. 21 (decreto): As despesas com os centros de medicina desportiva serão realizadas por cada um dos organismos mediante a constituição de fundos permanentes, nos termos do artigo 24.º do Decreto com força de lei n.º 18381, de 24 de Maio  -/
theorem Spent_20892 : dateBefore 24 5 1930 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 67/1988 art. 22 (decreto): 1 - No ano de 1988 mantém-se suspensa a aplicação da alínea b) do artigo 97.º do Decreto-Lei n.º 519-D1/79, de 29 de Dezembro, cujo subsídio irá até 60% dos encargos com o pessoal do Laboratório Nacional de Engenharia Ci -/
theorem Spent_20893 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 67/1988 art. 23 (decreto): É prorrogado até 31 de Dezembro de 1988 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho. -/
theorem Spent_20894 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 85/1988 art. 3 (decreto): 1 - Os agraciados até 31 de Dezembro de 1962 com as Ordens Militares da Torre e Espada, do Valor, Lealdade e Mérito e de Avis, cujos graus podiam ser atribuídos em número ilimitado até àquela data, conservam-se dignitári -/
theorem Spent_20895 : dateBefore 31 12 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings