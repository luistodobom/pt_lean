import PtLaw.Basic
import Gen.Acts.S049
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 20/1999 art. 2-B (corpo): A autorização e adjudicação de todos os aterros para resíduos industriais banais deverá estar concluída até 31 de Dezembro de 2000. -/
theorem Spent_17891 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 150/1999 art. 70-A (anexo): Relativamente aos factos tributários ocorridos até 31 de dezembro de 2022, as taxas previstas nas verbas 17.2.1 a 17.2.4 são agravadas em 50 %, excluindo contratos já celebrados e em execução. -/
theorem Spent_17892 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 3-B/2000 art. 39 (decreto): 1 - O Governo procederá a um aumento das pensões de velhice e de invalidez do regime especial de segurança social das actividades agrícolas (RESSAA) em, pelo menos, 7000$00 até 1 de Julho de 2001. 2 - Para os efeitos do  -/
theorem Spent_17893 : dateBefore 1 7 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 3-B/2000 art. 62 (decreto): O n.º 2 do artigo único do Decreto-Lei n.º 288/97, de 22 de Outubro, passa a ter a seguinte redacção: «Artigo único 1 - ... 2 - A REFER, E. P., é isenta de imposto do selo, quando este constitua seu encargo, até 31 de De -/
theorem Spent_17894 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 3-B/2000 art. 89 (decreto): Fica o Governo autorizado, através do Ministro das Finanças, a tomar as medidas necessárias para adequar os empréstimos contraídos até 31 de Dezembro de 1998 ao novo mercado de dívida na 3.ª fase da União Económica e Mon -/
theorem Spent_17895 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 109-B/2001 art. 9 (decreto): 1 - O montante global da participação dos municípios nos impostos do Estado é fixado em (euro) 2073121277, sendo o montante a atribuir a cada município o que consta do mapa X em anexo. 2 - O montante global do Fundo de F -/
theorem Spent_17896 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 109-B/2001 art. 47 (decreto): O n.º 2 do artigo único do Decreto-Lei n.º 288/97, de 22 de Outubro, passa a ter a seguinte redacção: «Artigo único 1 - ... 2 - A REFER, E. P., é isenta do imposto do selo, quando este constitua seu encargo, até 31 de De -/
theorem Spent_17897 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 109-B/2001 art. 62 (decreto): 1 - Todas as transferências provenientes do Orçamento do Estado para os fundos e serviços autónomos só podem ser movimentadas a partir de conta, aberta junto da Direcção-Geral do Tesouro, titulada pelo respectivo organis -/
theorem Spent_17898 : dateBefore 31 3 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings