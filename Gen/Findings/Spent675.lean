import PtLaw.Basic
import Gen.Acts.S675
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 94/2001 art. 8 (decreto): A assembleia geral da CoimbraPolis deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros -/
theorem Spent_21547 : dateBefore 15 3 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 4-A/2001/M art. 38 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 2002 que digam respeito a cobranças efectuadas em 2001 poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 2001. -/
theorem Spent_21548 : dateBefore 31 3 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 117/2001 art. 1 (decreto): Conjuntamente com as notas e moedas metálicas expressas em euros, cuja circulação tem início em 1 de Janeiro de 2002, continuarão a circular, até 28 de Fevereiro do mesmo ano, as notas e moedas metálicas expressas em esc -/
theorem Spent_21549 : dateBefore 1 1 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 117/2001 art. 4 (decreto): 1 - A troca das moedas referidas no n.º 2 do artigo 2.º por notas e moedas expressas em euros efectuar-se-á a partir de 2 de Janeiro de 2002 e até: a) 31 de Dezembro de 2002 na sede, filial, delegações regionais e agênci -/
theorem Spent_21550 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 117/2001 art. 10 (decreto): Durante o prazo de 20 anos contados a partir de 28 de Fevereiro de 2002, o Banco de Portugal receberá e pagará em euros as notas mencionadas no artigo 2.º que lhe forem apresentadas. Visto e aprovado em Conselho de Minis -/
theorem Spent_21551 : dateBefore 28 2 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 119/2001 art. 1 (decreto): 1 - O termo da liquidação da CNN - Companhia Nacional de Navegação, E. P., é fixado em 30 de Abril de 2001. 2 - A comissão liquidatária da CNN - Companhia Nacional de Navegação, E. P., deve apresentar às tutelas sectoria -/
theorem Spent_21552 : dateBefore 30 4 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 120/2001 art. 1 (decreto): 1 - O termo da liquidação da CTM - Companhia Portuguesa de Transportes Marítimos, E. P., é fixado em 30 de Abril de 2001. 2 - A comissão liquidatária da CTM - Companhia Portuguesa de Transportes Marítimos, E. P., deve ap -/
theorem Spent_21553 : dateBefore 30 4 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 132/2001 art. 1 (decreto): O presente diploma regula a dupla indicação, durante o período de 1 de Outubro de 2001 a 28 de Fevereiro de 2002, dos preços de venda de bens a retalho e de prestação de serviços cuja indicação seja obrigatória nos termo -/
theorem Spent_21554 : dateBefore 28 2 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings