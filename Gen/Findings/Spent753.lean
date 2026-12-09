import PtLaw.Basic
import Gen.Acts.S753
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 243/2007 art. 4 (anexo): 1 - Compete à Direcção-Geral das Actividades Económicas (DGAE) estabelecer um inventário da utilização de PFOS, até 31 de Outubro de 2008, para posterior envio às instâncias comunitárias, e que deve abranger: a) Os proce -/
theorem Spent_21798 : dateBefore 31 10 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 13/2007/A art. único (decreto): O relatório final da Comissão Eventual para Avaliação do Real Impacto na Região Autónoma dos Açores do Acordo de Cooperação e Defesa entre a República Portuguesa e os Estados Unidos da América, do Acordo Técnico e do Aco -/
theorem Spent_21799 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 16/2007/A art. 21 (decreto): 1 - As explorações de bovinos já existentes à data de entrada em vigor do presente diploma dispõem de um prazo até 31 de Dezembro de 2009 para concluírem a adaptação das respectivas instalações ao novo regime. 2 - No pra -/
theorem Spent_21800 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings