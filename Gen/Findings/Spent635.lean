import PtLaw.Basic
import Gen.Acts.S635
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 138/1998 art. 1 (decreto): 1 - O presente diploma estabelece regras fundamentais a observar no processo de transição para o euro, complementando o disposto no direito comunitário aplicável. 2 - Até 31 de Dezembro de 2001 poderão ser objecto de reg -/
theorem Spent_21406 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 138/1998 art. 2 (decreto): 1 - Deixam de ter curso legal e poder liberatório, a partir de 30 de Setembro de 1998, as moedas metálicas correntes com os valores faciais de $50 e de 2$50. 2 - A troca das referidas moedas efectua-se, a partir da entra -/
theorem Spent_21407 : dateBefore 30 9 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 138/1998 art. 9 (decreto): 1 - A partir de 1 de Janeiro de 1999 e até 31 de Dezembro de 2001, as entidades que sejam obrigadas a ter contabilidade organizada nos termos da lei comercial ou fiscal ou que por ela tenham optado podem elaborar essa co -/
theorem Spent_21408 : dateBefore 1 1 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 138/1998 art. 17 (decreto): 1 - Os contribuintes que, até 31 de Dezembro de 2001, tenham optado por ter a sua contabilidade em euros podem apresentar nesta moeda as suas declarações fiscais, bem como os balancetes progressivos do Razão geral, os ma -/
theorem Spent_21409 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 138/1998 art. 18 (decreto): 1 - O Orçamento do Estado é elaborado e executado em escudos até 31 de Dezembro de 2001. 2 - O disposto no número anterior não prejudica o uso do euro nas operações em que tal seja necessário, sendo salvaguardada a possi -/
theorem Spent_21410 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 315-A/1998 art. 9 (decreto): 1 - Os processos de candidaturas deverão ser apresentados, até 8 de Junho de 1998, na DGPA, organismo gestor do programa, ou suas Direcções Regionais do Norte e Centro, mediante formulário próprio, a que se deverão junta -/
theorem Spent_21411 : dateBefore 8 6 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 27/1998 art. 1 (decreto): No prazo de 90 dias a contar da publicação da presente lei, os profissionais de contabilidade que desde 1 de Janeiro de 1989 e até à data da publicação do Decreto-Lei n.º 265/95, de 17 de Outubro, tenham sido, durante tr -/
theorem Spent_21412 : dateBefore 1 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 164/1998 art. 1 (decreto): O relatório de gestão e os documentos de prestação de contas das sociedades que sejam apresentados pela primeira vez por força da revogação do artigo 264.º do Código das Sociedades Comerciais pelo artigo 6.º do Decreto-L -/
theorem Spent_21413 : dateBefore 31 7 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings