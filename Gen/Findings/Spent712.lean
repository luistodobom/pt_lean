import PtLaw.Basic
import Gen.Acts.S712
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 283/2004 art. 23 (decreto): 1 - No caso das candidaturas apresentadas no âmbito do Regulamento n.º 2080/92, por cessantes do regime de cessação de actividade instituído pelo Regulamento (CEE) n.º 2079/92 , recepcionadas no IFADAP até 31 de Dezembro -/
theorem Spent_21671 : dateBefore 6 1 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 57/2004 art. 14 (decreto): Assumem as competências de serviços processadores, durante o ano 2004, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilística, pro -/
theorem Spent_21672 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 57/2004 art. 45 (decreto): É prorrogado até 31 de Dezembro de 2004 o prazo previsto no artigo 1.º do Decreto-Lei n.º 297/87, de 31 de Julho. CAPÍTULO III Execução do orçamento da segurança social -/
theorem Spent_21673 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 3/2004 art. 2 (decreto): 1 - As funções do Governo depositário, previstas nos artigos 22.º a 26.º da COTIF 1980, são assumidas pela OTIF enquanto depositário provisório, desde a abertura do presente Protocolo à assinatura e até à data da sua ent -/
theorem Spent_21674 : dateBefore 23 5 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2004/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio,  -/
theorem Spent_21675 : dateBefore 31 1 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings