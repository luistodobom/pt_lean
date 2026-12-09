import PtLaw.Basic
import Gen.Acts.S017
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 73/1999 art. 10 (corpo): 1 - As referências feitas a euros nos artigos 5.º e 6.º, e sem prejuízo do que neles se dispõe, consideram-se feitas, até 31 de Dezembro de 2001, ao correspondente valor em escudos, mediante a aplicação da taxa de conver -/
theorem Spent_17606 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 486/1999 art. 6 (decreto): 1 - A partir do dia 1 de Janeiro de 2000 as instituições de crédito autorizadas a receber valores mobiliários para registo e depósito e a executar ordens de bolsa podem ser membros de qualquer bolsa, não sendo aplicável  -/
theorem Spent_17607 : dateBefore 1 1 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 195/1999 art. 6 (corpo): 1 - As cauções prestadas pelos consumidores, em numerário, cheque ou transferência eletrónica, até à data da entrada em vigor do presente diploma são restituídas aos consumidores ou aos seus herdeiros, após atualização n -/
theorem Spent_17609 : dateBefore 1 1 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 195/1999 art. 6-C (corpo): 1 - Cumprido o estabelecido no artigo anterior, se a caução não tiver sido restituída pelas entidades que asseguram o fornecimento de serviços públicos essenciais, o consumidor pode reclamar o respetivo montante junto da -/
theorem Spent_17610 : dateBefore 31 7 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 343/1999 art. 133 (anexo): É prorrogada até 30 de Setembro de 2003 a validade do processo de selecção de candidatos a que se refere a lista publicada no Diário da República, 2.ª série, de 2 de Setembro de 1996. -/
theorem Spent_17611 : dateBefore 30 9 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 191/1999 art. 48 (anexo): Para efeitos do disposto no n.º 2 do artigo 15.º e até 31 de Dezembro de 2001, os meios de pagamento utilizados têm de ter a mesma denominação. -/
theorem Spent_17612 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 191/1999 art. 49 (anexo): Os protocolos estabelecidos com as entidades colaboradoras na cobrança, que se encontrem actualmente em execução, serão, ouvidas as entidades administradoras das respectivas receitas e na medida do que for necessário, ob -/
theorem Spent_17613 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings