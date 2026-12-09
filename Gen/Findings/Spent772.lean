import PtLaw.Basic
import Gen.Acts.S772
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1219-A/2008 art. 1 (decreto): 1 - Podem solicitar a concessão extraordinária de garantias pessoais do Estado ao abrigo da Lei n.º 60-A/2008, de 20 de Outubro, e em conformidade com o disposto na presente portaria, as instituições de crédito com sede  -/
theorem Spent_21851 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1229-B/2008 art. 3 (anexo): Ao Regulamento aprovado pela Portaria n.º 596-B/2008, de 8 de Julho, é aditado o n.º 5 do artigo 10.º, com a seguinte redacção: "1 - ... 2 - ... 3 - ... 4 - ... 5 - No ano de 2008 os pedidos de apoio são submetidos no pe -/
theorem Spent_21852 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 210/2008 art. 23 (decreto): As obras em curso no porto da Figueira da Foz mantêm-se sob a responsabilidade do IPTM, I. P., nomeadamente em termos financeiros, sem prejuízo da fiscalização a que estas se encontram obrigadas por lei, até ao final do  -/
theorem Spent_21853 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings