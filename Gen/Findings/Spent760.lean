import PtLaw.Basic
import Gen.Acts.S760
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 84-A/2007 art. 33 (decreto): 1 - As entidades beneficiárias devem manter à disposição das autoridades comunitárias e nacionais todos os documentos que integram os processos contabilístico e técnico-pedagógico até 31 de Dezembro de 2020, independente -/
theorem Spent_21811 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 84-A/2007 art. 52 (decreto): 1 - No âmbito do período de programação 2007-2013, podem ser consideradas elegíveis as despesas efectivamente realizadas e pagas pelas entidades beneficiárias, antes da aprovação das candidaturas que as integram, desde q -/
theorem Spent_21812 : dateBefore 31 1 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 60-A/2007 art. 4 (decreto): 1 - O Acto de Revisão deve estar aberto para assinatura pelos Estados Contratantes no Instituto Europeu de Patentes, em Munique, até 1 de Setembro de 2001. 2 - Este Acto de Revisão será sujeito a ratificação; os instrume -/
theorem Spent_21813 : dateBefore 1 9 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 60-A/2007 art. 7 (decreto): 1 - A versão revista da Convenção aplica-se a todos os pedidos de patente europeia apresentados após a sua entrada em vigor, assim como a todas as patentes concedidas com base nesses pedidos. Não se aplica a patentes eur -/
theorem Spent_21814 : dateBefore 30 6 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 60-A/2007 art. 165 (decreto): 1 - A presente Convenção está aberta até 5 de Abril de 1974 à assinatura dos Estados que participaram na Conferência Intergovernamental para a Instituição de um Sistema Europeu de Concessão de Patentes ou que foram infor -/
theorem Spent_21815 : dateBefore 5 4 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1584/2007 art. 2 (decreto): É aberto um período de candidaturas para projectos ou acções a iniciar durante o ano de 2008, no prazo de 30 dias a contar da data de entrada em vigor da presente portaria. -/
theorem Spent_21816 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 22/2007/A art. único (decreto): O relatório final da Comissão Eventual para Avaliação do Real Impacte na Região Autónoma dos Açores do Acordo de Cooperação e Defesa entre a República Portuguesa e os Estados Unidos da América, do Acordo Técnico e do Aco -/
theorem Spent_21817 : dateBefore 30 4 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 392-B/2007 art. 1 (decreto): O prazo a que se refere o n.º 2 do artigo 6.º do Decreto-Lei n.º 270/2002, de 2 de Dezembro, na redacção dos Decretos-Leis n.os 127/2006, de 4 de Julho, e 242-A/2006, de 29 de Dezembro, é prorrogado até 30 de Junho de 20 -/
theorem Spent_21818 : dateBefore 30 6 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings