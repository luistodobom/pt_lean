import PtLaw.Basic
import Gen.Acts.S733
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 24/2006 art. 14 (decreto): Até 1 de Janeiro de 2005, as Partes Contratantes deverão adoptar e publicar as disposições legislativas, regulamentares e administrativas necessárias para dar cumprimento ao presente Acordo. Feito nas línguas portuguesa  -/
theorem Spent_21746 : dateBefore 1 1 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 72/2006 art. 32 (anexo2): 1 - O Instituto do Ambiente envia, anualmente, à Comissão Europeia um relatório sobre a aplicação do presente diploma, incluindo, em particular, informação sobre: a) Atribuição de licenças de emissão; b) Utilização de UR -/
theorem Spent_21747 : dateBefore 30 6 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 314/2006 art. único (decreto): O prazo para apresentação da declaração anual de rendimentos do pensionista e do documento comprovativo da sua qualidade de pensionista, previstos nos artigos 1.º e 2.º da Portaria n.º 91/2006, de 27 de Janeiro, é prorro -/
theorem Spent_21748 : dateBefore 30 4 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 345/2006 art. 30 (decreto): O prazo estipulado no artigo 8.º para apresentação das candidaturas das entidades promotoras referentes ao ano de 2005 é prorrogado até ao dia 13 de Março de 2006. -/
theorem Spent_21749 : dateBefore 13 3 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings