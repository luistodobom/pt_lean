import PtLaw.Basic
import Gen.Acts.S744
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 7/2007/A art. único (decreto): O relatório final da Comissão Eventual para a Revisão do Estatuto Político-Administrativo da Região Autónoma dos Açores será apresentado ao Plenário da Assembleia até ao mês de Junho de 2007. Aprovada pela Assembleia Leg -/
theorem Spent_21775 : dateBefore 25 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 50-C/2007 art. 12 (decreto): Assumem as competências de serviços processadores, durante o ano de 2007, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilística,  -/
theorem Spent_21776 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 50-C/2007 art. 53 (decreto): 1 - À Direcção-Geral das Autarquias Locais compete calcular, para cada município, os limites de endividamento municipal e da dívida previstos na Lei n.º 2/2007, de 15 de Janeiro. 2 - Os montantes máximos de endividamento -/
theorem Spent_21777 : dateBefore 15 4 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 50-C/2007 art. 56 (decreto): 1 - Durante o ano de 2007, os despachos a que se referem o n.º 2 do artigo 33.º do Decreto-Lei n.º 106/98, de 24 de Abril, e o n.º 2 do artigo 2.º e o n.º 2 do artigo 5.º do Decreto-Lei n.º 192/95, de 28 de Julho, são da -/
theorem Spent_21778 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 50-C/2007 art. 60 (decreto): A assunção de encargos durante o ano de 2007, nos termos do artigo 110.º da Lei n.º 53-A/2006, de 29 de Dezembro, depende de autorização do Ministro da Defesa Nacional. CAPÍTULO IV Disposições finais -/
theorem Spent_21779 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 50-C/2007 art. 62 (decreto): O regime especial previsto no artigo 14.º do Decreto-Lei n.º 25/2007, de 7 de Fevereiro, é prorrogado até 31 de Dezembro de 2007. -/
theorem Spent_21780 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 237/2007 art. único (decreto): Os cartórios notariais públicos do continente e da Região Autónoma dos Açores, com excepção dos previstos no artigo 127.º do Estatuto do Notariado, são anexados aos serviços anexados, às conservatórias do registo predial -/
theorem Spent_21781 : dateBefore 22 2 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings