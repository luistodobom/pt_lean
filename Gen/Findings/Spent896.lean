import PtLaw.Basic
import Gen.Acts.S896
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 201-A/2017 art. 16 (decreto): 1 - O fornecimento do livro de reclamações em formato físico, com nova folha de instruções e folha para aplicação de averbamentos, está disponível a partir de 15 de outubro de 2017. 2 - O averbamento ao livro de reclamaç -/
theorem Spent_22353 : dateBefore 1 1 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 201-A/2017 art. 17 (decreto): 1 - A presente portaria revoga a Portaria n.º 1288/2005, de 15 de dezembro, alterada pelas Portarias n.os 70/20087, de 23 de janeiro, e 896/2008, de 18 de agosto. 2 - Sem prejuízo do disposto no número anterior, o anexo  -/
theorem Spent_22354 : dateBefore 14 10 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 211-A/2017 art. 38 (decreto): 1 - O resultado final de cada candidato exprime-se através de uma das seguintes situações: a) Colocado (par instituição/curso); b) Não colocado; c) Excluído da candidatura. 2 - A decisão de não colocado e de excluído da  -/
theorem Spent_22355 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 211-A/2017 art. 53 (decreto): Pela emissão de documentos que visem comprovar os resultados de um processo de candidatura ao ensino superior no ano de 2017 ou em anos anteriores, ou a satisfação de condições para a candidatura ao ensino superior portu -/
theorem Spent_22356 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 228/2017 art. 3 (decreto): Sem prejuízo do disposto no Artigo 16.º da Portaria n.º 267/2013, de 19 de agosto, os cursos com planos de estudo próprios que funcionaram nos quatro ciclos de estudos, 2013/2014 a 2016/2017, no Colégio Salesianos Porto, -/
theorem Spent_22357 : dateBefore 19 7 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings