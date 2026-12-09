import PtLaw.Basic
import Gen.Acts.S732
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 50-A/2006 art. 10 (decreto): 1 - Assumem as competências de serviços processadores, durante o ano de 2006, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilísti -/
theorem Spent_21742 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50-A/2006 art. 21 (decreto): 1 - As despesas a satisfazer no âmbito da Resolução do Conselho de Ministros n.º 4/2006, de 16 de Janeiro, por conta das dotações inscritas no capítulo 03, divisão 06, subdivisão 01, do orçamento de funcionamento do Mini -/
theorem Spent_21743 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50-A/2006 art. 51 (decreto): 1 - Durante o ano de 2006, os despachos a que se referem o n.º 2 do artigo 33.º do Decreto-Lei n.º 106/98, de 24 de Abril, e o n.º 2 do artigo 2.º e o n.º 2 do artigo 5.º do Decreto-Lei n.º 192/95 são da competência do m -/
theorem Spent_21744 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 14/2006/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Vice-Presidente do Governo Regional, poderão ser constituídos fundos de maneio por conta das dotações inscrita -/
theorem Spent_21745 : dateBefore 31 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings