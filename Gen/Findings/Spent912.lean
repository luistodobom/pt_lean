import PtLaw.Basic
import Gen.Acts.S912
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 26/2018/M art. 42 (decreto): Durante o ano de 2019, ficam suspensos os fundos escolares previstos nos artigos 31.º a 34.º do Decreto Legislativo Regional n.º 4/2000/M, de 31 de janeiro, alterado e republicado pelo Decreto Legislativo Regional n.º 21 -/
theorem Spent_22434 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 26/2018/M art. 47 (decreto): Durante o ano de 2019, o Governo Regional procede a um levantamento das carreiras especiais da administração pública regional ainda não revistas bem como das subsistentes, por forma a tomar medidas legislativas a um adeq -/
theorem Spent_22435 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 26/2018/M art. 68 (decreto): No ano de 2019, o Governo Regional concretiza na Região Autónoma da Madeira a aprovação da Estratégia e do Plano de Ação de combate ao Desperdício Alimentar. -/
theorem Spent_22436 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 26/2018/M art. 77 (decreto): As receitas depositadas nos cofres da Região Autónoma da Madeira até 31 de janeiro de 2020, que digam respeito a cobranças efetuadas em 2019, podem excecionalmente ser consideradas com referência a 31 de dezembro de 2019 -/
theorem Spent_22437 : dateBefore 31 1 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 26/2018/M art. 80 (decreto): É prorrogado, até 31 de dezembro de 2019, o regime excecional a que se refere o n.º 4 do artigo 2.º do Decreto Legislativo Regional n.º 30/2013/M, de 10 de dezembro. -/
theorem Spent_22438 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 6/2019 art. 1 (decreto): A presente lei confere ao Governo autorização para legislar sobre o regime de elaboração e execução do XVI Recenseamento Geral da População e do VI Recenseamento Geral da Habitação, a realizar em todo o território nacion -/
theorem Spent_22439 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 6/2019 art. 6 (decreto): 1 - Os trabalhadores em funções públicas que, na data da entrada em vigor do presente decreto-lei, se encontrem a menos de seis meses de completar 70 anos de idade, podem apresentar o requerimento previsto no n.º 1 do ar -/
theorem Spent_22440 : dateBefore 30 6 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings