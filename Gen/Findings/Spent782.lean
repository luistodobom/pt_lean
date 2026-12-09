import PtLaw.Basic
import Gen.Acts.S782
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 8/2009/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Vice-Presidente do Governo Regional, poderão ser constituídos fundos de maneio, por conta das dotações inscrit -/
theorem Spent_21896 : dateBefore 31 1 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 609-A/2009 art. 1 (decreto): 1 - É revogado o n.º 3 do artigo 18.º do Regulamento de Aplicação das Acções n.os 3.1 e 3.2, aprovado pela Portaria n.º 448-A/2001, de 3 de Maio, republicado pela Portaria n.º 456/2006, de 16 de Maio, e alterado pela Por -/
theorem Spent_21897 : dateBefore 31 8 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 137/2009 art. 1 (decreto): O prazo para a apresentação do requerimento a que se refere o artigo 89.º do Decreto-Lei n.º 226-A/2007, de 31 de Maio, é prorrogado até 31 de Maio de 2010. -/
theorem Spent_21898 : dateBefore 31 5 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 612/2009 art. único (decreto): No 1.º parágrafo da Portaria n.º 409/2008, de 9 de Junho, onde se lê "válida até 1 de Março de 2008, e transferida a sua gestão para o Clube de Caçadores de Viana do Castelo» deve ler-se "válida até 1 de Março de 2008, e -/
theorem Spent_21899 : dateBefore 27 5 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 666/2009 art. 27 (anexo): 1 - ... 2 - As despesas efectuadas após 1 de Janeiro de 2009 são consideradas elegíveis quando os candidatos apresentem os pedidos de apoio a concursos cujos avisos de abertura sejam publicados no ano de 2009 e as respec -/
theorem Spent_21900 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings