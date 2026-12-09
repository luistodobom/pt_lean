import PtLaw.Basic
import Gen.Acts.S742
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 1/2007/A art. único (decreto): O relatório final da Comissão Eventual para Avaliação do Real Impacto na Região Autónoma dos Açores do Acordo de Cooperação e Defesa entre a República Portuguesa e os Estados Unidos da América, do Acordo Técnico e do Aco -/
theorem Spent_21762 : dateBefore 31 5 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 3/2007/M art. 33 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2008 que digam respeito a cobranças efectuadas em 2007 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2007. -/
theorem Spent_21763 : dateBefore 31 3 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 77/2007 art. 2 (decreto): Para efeitos do disposto no n.º 1 do artigo 9.º do Decreto-Lei n.º 232/2005, de 29 de Dezembro, o valor de referência do complemento solidário para idosos é actualizado pela aplicação de 3,3%, correspondente à estimativa -/
theorem Spent_21764 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 77/2007 art. 3 (decreto): Para efeitos do disposto no n.º 3 do artigo 9.º do Decreto-Lei n.º 232/2005, de 29 de Dezembro, o montante de complemento solidário para idosos atribuído é actualizado pela aplicação de 3,3% de aumento, correspondente à  -/
theorem Spent_21765 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 5/2007/M art. 11 (decreto): A atribuição do título "Município da Cultura» no ano de 2007 é realizada por convite do Governo Regional, na impossibilidade de cumprir o calendário definido para a apresentação e escolha de uma candidatura, conforme pre -/
theorem Spent_21766 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 15/2007 art. 19 (decreto): 1 - Aos docentes que à data da entrada em vigor do presente decreto-lei se encontrem em situação de requisição, destacamento ou comissão de serviço para o exercício de funções não docentes de natureza técnico-pedagógica  -/
theorem Spent_21767 : dateBefore 31 8 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings