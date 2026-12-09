import PtLaw.Basic
import Gen.Acts.S257
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 143/1973 art. 1 (decreto): 1. As actuais pensões de sobrevivência a cargo do Montepio dos Servidores do Estado, compreendendo o suplemento estabelecido pelo Decreto n.º 37134, de 5 de Novembro de 1948, são aumentadas nos termos seguintes: a) Até 2 -/
theorem Spent_20003 : dateBefore 5 11 1948 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 154/1973 art. 2 (decreto): 2. O comandante-geral de Segurança terá direito aos vencimentos da sua patente e a uma gratificação, a fixar pelo Governador-Geral, até 6000$00 mensais. 2. Esta disposição considera-se em vigor a partir de 1 de Janeiro d -/
theorem Spent_20004 : dateBefore 1 1 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 154/1973 art. 6 (decreto): 1. Os membros da comissão de terras que funciona junto dos Serviços de Obras Públicas e Transportes serão remunerados por meio de senhas de presença, nos termos do artigo 15.º do Decreto n.º 268/70, de 15 de Junho, caben -/
theorem Spent_20005 : dateBefore 7 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 154/1973 art. 11 (decreto): As listas elaboradas ao abrigo do n.º 1 do artigo 1.º e do n.º 2 do artigo 2.º do Decreto n.º 456/71 são válidas para efeitos de promoção, nos termos do mesmo diploma, em relação às vagas que ocorrerem nos quadros aduane -/
theorem Spent_20006 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 159/1973 art. 1 (decreto): Para os fins previstos na Lei n.º 2133, de 20 de Dezembro de 1967, é autorizada a emissão de um empréstimo interno, amortizável, denominado "Obrigações do Tesouro, 5%, 1973 - III Plano de Fomento», até à importância tota -/
theorem Spent_20007 : dateBefore 20 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 177/1973 art. 42 (decreto): 1. De forma a evitarem-se duplicações de benefícios, as actividades das organizações de pessoal existentes nos serviços ou estabelecimentos dependentes do Ministério da Educação Nacional serão coordenadas pela Obra Socia -/
theorem Spent_20008 : dateBefore 6 4 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings