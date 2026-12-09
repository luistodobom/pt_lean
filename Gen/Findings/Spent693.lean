import PtLaw.Basic
import Gen.Acts.S693
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 183/2002 art. 3 (decreto): 1 - É permitida até 31 de Dezembro de 2002 a comercialização de produtos que contenham "carne(s)» como ingrediente e que estejam conformes com o Decreto-Lei n.º 560/99, de 18 de Dezembro. 2 - A partir de 1 de Janeiro de  -/
theorem Spent_21611 : dateBefore 1 1 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 184/2002 art. 1 (decreto): O período de funcionamento em regime de instalação do Fundo de Apoio ao Estudante, criado pela Lei n.º 113/97, de 16 de Setembro, é prorrogado até 31 de Dezembro de 2002, ou até à entrada em vigor do diploma que aprove a -/
theorem Spent_21612 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1056/2002 art. 15 (anexo): 1 - Os beneficiários de apoios financeiros a programas anuais devem apresentar ao IPAE, até 31 de Março de 2004, o relatório e contas detalhado da execução da actividade desenvolvida. 2 - Os beneficiários de apoios finan -/
theorem Spent_21613 : dateBefore 31 3 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1056/2002 art. 14 (anexo2): 1 - Os beneficiários de apoios financeiros a programas anuais devem apresentar ao IPAE, até 31 de Março de 2004, o relatório e contas detalhado da execução da actividade desenvolvida. 2 - Os beneficiários de apoios finan -/
theorem Spent_21614 : dateBefore 31 3 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1056/2002 art. 14 (anexo3): 1 - Os beneficiários de apoios financeiros a programas anuais devem apresentar ao IPAE, até 31 de Março de 2004, o relatório e contas detalhado da execução da actividade desenvolvida. 2 - Os beneficiários de apoios finan -/
theorem Spent_21615 : dateBefore 31 3 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 17/2002/M art. 1 (anexo): 1 - Até ao ano de 2012, o limite máximo de alojamento turístico para a Região Autónoma da Madeira é fixado em 35000 camas na ilha da Madeira e 4000 camas na ilha de Porto Santo. 2 - Estes limites distribuem-se da seguint -/
theorem Spent_21616 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings