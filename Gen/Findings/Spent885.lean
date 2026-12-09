import PtLaw.Basic
import Gen.Acts.S885
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 38/2016 art. 3 (decreto): No cálculo dos pagamentos por conta a efetuar durante os períodos de tributação que se iniciem em 2016, pode ser considerado o imposto que seria liquidado nos termos do n.º 1 do artigo 90.º do Código do Imposto sobre o R -/
theorem Spent_22268 : dateBefore 1 4 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 193/2016 art. 3 (decreto): Serão efetuados os acertos necessários aos montantes a transferir para as entidades referidas nas alíneas a) e b) do artigo 2.º da Portaria n.º 37/2016, de 4 de março, na redação conferida pela presente portaria, de modo -/
theorem Spent_22269 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 21/2016 art. 1 (decreto): O prazo previsto no n.º 1 do artigo 3.º do Decreto-Lei n.º 165/2014, de 5 de novembro, é prorrogado até um ano a contar da data de entrada em vigor da presente lei, e com efeitos a 2 de janeiro de 2016, sendo o regime pr -/
theorem Spent_22270 : dateBefore 2 1 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 199-B/2016 art. 38 (decreto): 1 - O resultado final de cada candidato exprime-se através de uma das seguintes situações: a) Colocado (par instituição/curso); b) Não colocado; c) Excluído da candidatura. 2 - A decisão de não colocado e de excluído dev -/
theorem Spent_22271 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 199-B/2016 art. 53 (decreto): Pela emissão de documentos que visem comprovar os resultados de um processo de candidatura ao ensino superior no ano de 2016 ou em anos anteriores, ou a satisfação de condições para a candidatura ao ensino superior portu -/
theorem Spent_22272 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 40/2016 art. 7 (decreto): 1 - A validade das cartas de condução das categorias AM, A1, A2, A, B1, B e BE emitidas a partir de 2 de janeiro de 2013 é a que consta averbada no respetivo título, devendo ser revalidadas no seu termo e, posteriormente -/
theorem Spent_22273 : dateBefore 2 1 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings