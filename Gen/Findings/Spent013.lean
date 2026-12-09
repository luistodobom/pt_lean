import PtLaw.Basic
import Gen.Acts.S013
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 136/1994 art. 14 (corpo): É permitida a colocação no mercado e em serviço dos aparelhos que satisfaçam a regulamentação em vigor à data da publicação do presente diploma até 31 de Dezembro de 1997. -/
theorem Spent_17577 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 170/1994 art. 2 (corpo): 2 - O encargo com as pensões de reforma ou de aposentação será suportado pela Caixa Geral de Aposentações, com efeitos a partir de 1 de Julho de 1994. 3 - A Caixa Geral de Aposentações fixará as pensões transitórias que  -/
theorem Spent_17578 : dateBefore 1 7 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 168/1994 art. 4 (decreto): 1 - O EIA é elaborado nas condições constantes da base LXVIII das bases da concessão e deve ser submetido à aprovação do concedente até 30 de Junho de 1994, considerando-se tacitamente aprovado 120 dias após a data da su -/
theorem Spent_17579 : dateBefore 30 6 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 168/1994 art. 5 (decreto): Durante a execução do EIA, a concessionária submeterá à apreciação do concedente os seguintes documentos: a) Até 20 de Maio de 1994, o relatório de progresso da preparação do EIA relativo ao conteúdo indicado nas alíneas -/
theorem Spent_17580 : dateBefore 14 6 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 168/1994 art. 10 (decreto): Em garantia do cumprimento das obrigações contratuais emergentes do primeiro contrato de concessão, a concessionária apresentará ao GATTEL documento comprovativo da prorrogação, até 31 de Janeiro de 1995, da caução prest -/
theorem Spent_17581 : dateBefore 31 1 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 168/1994 art. 12 (decreto): 1 - O concedente poderá, a qualquer momento e até 31 de Janeiro de 1995, rescindir o acordo intercalar e pôr termo à concessão, caso se torne certa a impossibilidade de verificação de qualquer das condições previstas no  -/
theorem Spent_17582 : dateBefore 31 1 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 177/1994 art. 21 (corpo): 1 - Os projectos de grande relevância industrial já iniciados no ano de 1993 e que apresentem a respectiva candidatura no âmbito do PEDIP II até ao 60.º dia posterior à entrada em vigor da respectiva regulamentação são c -/
theorem Spent_17583 : dateBefore 31 12 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48/1995 art. 10 (corpo): Nos processos instaurados até 31 de Dezembro de 1987, a prescrição do procedimento criminal suspende-se durante o tempo em que o procedimento criminal esteja pendente, a partir da notificação do despacho de pronúncia ou  -/
theorem Spent_17584 : dateBefore 31 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48/1995 art. 11 (corpo): Nos processos instaurados até 31 de Dezembro de 1987, a prescrição do procedimento criminal interrompe-se: a) Com a notificação para as primeiras declarações para comparência ou interrogatório do agente, como arguido, na -/
theorem Spent_17585 : dateBefore 31 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings