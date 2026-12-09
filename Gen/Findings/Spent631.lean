import PtLaw.Basic
import Gen.Acts.S631
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 21-B/1998 art. 1 (decreto): 1 - É prorrogado até 31 de Dezembro de 1998 o funcionamento em regime de instalação da Escola Superior de Tecnologia, Gestão, Arte e Design das Caldas da Rainha, criada, no Instituto Politécnico de Leiria, pelo n.º 2 do  -/
theorem Spent_21387 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1-A/1998/M art. 4 (decreto): 1 - Fica o Governo Regional autorizado, no âmbito do apoio extraordinário, a transferir para os municípios da Região até ao montante de 1,2 milhões de contos. 2 - A distribuição, por cada município, das verbas previstas  -/
theorem Spent_21388 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1-A/1998/M art. 8 (decreto): 1 - Fica o Governo Regional autorizado a contrair empréstimos amortizáveis, internos e externos, até ao montante de 21 milhões de contos e dentro dos limites de endividamento fixados na Lei do Orçamento do Estado para 19 -/
theorem Spent_21389 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1-A/1998/M art. 32 (decreto): As receitas depositadas nos cofres da Região até 31 de Março de 1999, que digam respeito a cobranças efectuadas em 1998, poderão excepcionalmente ser consideradas com referência a 31 de Dezembro de 1998. -/
theorem Spent_21390 : dateBefore 31 3 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 1-B/1998/A art. 11 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio,  -/
theorem Spent_21391 : dateBefore 31 1 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 26/1998 art. 1 (decreto): 1 - As presentes normas provisórias, adiante designadas por NPL, estabelecem as principais regras a que deve obedecer a ocupação, o uso e transformação do solo, visando a coerente organização dos aglomerados urbanos da c -/
theorem Spent_21392 : dateBefore 19 1 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings