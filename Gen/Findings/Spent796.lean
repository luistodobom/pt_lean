import PtLaw.Basic
import Gen.Acts.S796
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 171/2010 art. 2 (decreto): As candidaturas conjuntas apresentadas na campanha de 2008-2009 que não estejam ainda executadas e que não tenham solicitado pedido de pagamento antecipado podem ainda fazê-lo até 30 de Junho de 2010, devendo encontrar-s -/
theorem Spent_21952 : dateBefore 30 6 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 172-A/2010 art. 1 (decreto): 1 - O número de estagiários admitidos à frequência da edição do PEPAC com início no ano de 2010 é 5000. 2 - O número de estagiários destinado às entidades promotoras de acordo com as áreas de educação e formação (CNAEF)  -/
theorem Spent_21953 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 22/2010 art. 1 (decreto): O artigo 3.º do Decreto-Lei n.º 165-C/2009, de 28 de Julho, passa a ter a seguinte redacção: "Artigo 3.º [...] 1 - ... 2 - Com a entrada em vigor do presente decreto-lei cessam todas as comissões de serviço, nomeações e  -/
theorem Spent_21954 : dateBefore 31 8 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- LO 1/2010 art. 4 (decreto): 1 - Sem prejuízo do disposto na presente lei, durante o ano de 2010, cada uma das Regiões Autónomas não poderá aumentar a dívida regional em montante superior a (euro) 50 000 000. 2 - Excepcionalmente, nos anos de 2011 a -/
theorem Spent_21955 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 183/2010 art. 19 (decreto): As acções desenvolvidas no âmbito da presente Iniciativa devem estar concluídas até 30 de Junho de 2011. O Secretário de Estado do Emprego e da Formação Profissional, Valter Victorino Lemos, em 16 de Março de 2010. -/
theorem Spent_21956 : dateBefore 30 6 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 25/2010 art. 1 (decreto): É prorrogado o âmbito de vigência do Decreto-Lei n.º 48/2008, de 13 de Março, alterado pelo Decreto-Lei n.º 31/2009, de 4 de Fevereiro, até 31 de Dezembro de 2010, com as alterações decorrentes do artigo seguinte. -/
theorem Spent_21957 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 29/2010 art. 1 (decreto): Os artigos 1.º e 11.º do Decreto-Lei n.º 34/2009, de 6 de Fevereiro, passam a ter a seguinte redacção: "Artigo 1.º [...] 1 - ... 2 - O procedimento de ajuste directo apenas pode ser adoptado para a celebração de contrato -/
theorem Spent_21958 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 193/2010 art. 1 (decreto): Em derrogação do disposto na alínea b) do artigo 8.º do Regulamento da Pesca por Arte de Armadilha, aprovado pela Portaria n.º 1102-D/2002, de 22 de Dezembro, alterada pela Portaria n.º 419-A/2001, de 18 de Abril, pela P -/
theorem Spent_21959 : dateBefore 30 9 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 30/2010 art. 4 (decreto): 1 - ... a) ... b) ... c) ... d) ... e) ... f) ... g) ... h) ... i) ... j) ... l) ... m) ... n) ... o) Preparar, publicar e apresentar à Comissão Europeia, até 30 de Setembro de 2011, a lista das instalações que, no terri -/
theorem Spent_21960 : dateBefore 1 1 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings