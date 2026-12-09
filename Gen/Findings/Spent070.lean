import PtLaw.Basic
import Gen.Acts.S070
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 246/2016 art. 16 (decreto): 1 - A obrigatoriedade de apresentação de peças processuais e documentos por via eletrónica prevista no n.º 1 do artigo 3.º aplica-se aos atos praticados pelos administradores judiciais a partir de 1 de novembro de 2016.  -/
theorem Spent_18319 : dateBefore 1 11 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 219/2016 art. 4 (decreto): 1 - Aos instrumentos de gestão territorial aprovados antes da entrada em vigor da presente portaria que tenham como referência, para efeitos da edificabilidade, os valores constantes do artigo 1.º do Regulamento aprovado -/
theorem Spent_18320 : dateBefore 13 7 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 148-A/2016 art. 3 (decreto): Os fabricantes e importadores de produtos do tabaco e de cigarros eletrónicos e recargas apresentam e atualizam as informações a que se refere o artigo anterior por meio de um ponto de acesso eletrónico comum para a apre -/
theorem Spent_18321 : dateBefore 20 5 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 145/2017 art. 18 (corpo): 1 - Os modelos de guias de acompanhamento de resíduos aprovados pela Portaria n.º 335/97, de 16 de maio, e pela Portaria n.º 417/2008, de 11 de junho, podem ser utilizados até 31 de dezembro de 2017, data a partir da qua -/
theorem Spent_18322 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 145/2017 art. 19 (corpo): 1 - São revogados: a) A Portaria n.º 335/97, de 16 de maio, com exceção do disposto nos artigos 6.º, 7.º e do anexo, que se mantêm em vigor até ao dia 31 de dezembro de 2017, caso o interessado exerça a faculdade previst -/
theorem Spent_18323 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 150/2017 art. 16 (decreto): 1 - Os membros de cada uma das CAB a que se referem as alíneas a) a c) e e) a g) do n.º 1 e a alínea a) do n.º 2 do artigo 4.º, bem como os membros da Comissão Coordenadora, são nomeados até ao dia 11 de maio de 2017. 2  -/
theorem Spent_18324 : dateBefore 11 5 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings