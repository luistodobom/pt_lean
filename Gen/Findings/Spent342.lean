import PtLaw.Basic
import Gen.Acts.S342
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 38-A/1978 art. 23 (anexo): 1 - Aos trabalhadores abrangidos por esta portaria aplica-se o regime geral de diuturnidades em vigor para os funcionários públicos, considerando-se para o efeito todo o tempo de serviço prestado às instituições de previ -/
theorem Spent_20387 : dateBefore 1 1 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2/1978/A art. 2 (decreto): 1 - Nos casos em que a Região não dispuser de habitações para satisfação do disposto no artigo 6.º do Decreto Regional n.º 8/77/A, será concedido um subsídio mensal correspondente à renda, até ao limite máximo de 5000$00 -/
theorem Spent_20388 : dateBefore 6 1 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 14/1978 art. 2 (decreto): Os encargos resultantes da execução do contrato, a custear, nos anos de 1978 e 1979, por verbas a inscrever no orçamento da Secretaria-Geral do Ministério do Trabalho, não poderão exceder as seguintes quantias: Em 1978 . -/
theorem Spent_20389 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 5/1978 art. 2 (decreto): 1 - As sociedades de seguros que exerçam a sua actividade em Portugal ficam sujeitas ao pagamento ao Instituto Nacional de Seguros de uma taxa, fixada anualmente pelo Ministro das Finanças, até ao limite de 1% sobre a to -/
theorem Spent_20390 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings