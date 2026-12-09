import PtLaw.Basic
import Gen.Acts.S766
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 424-A/2008 art. 13 (decreto): Este regime vigora durante os anos de 2008 e 2009. -/
theorem Spent_21832 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 13/2008 art. 1 (decreto): O artigo 52.º do Decreto Regulamentar n.º 84-A/2007, de 10 de Dezembro, rectificado pela Declaração de Rectificação n.º 3/2008, de 30 de Janeiro, passa a ter a seguinte redacção: "Artigo 52.º [...] 1 - ... 2 - O disposto -/
theorem Spent_21833 : dateBefore 30 6 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 110/2008 art. 1 (decreto): O prazo a que se refere o n.º 2 do artigo 6.º do Decreto-Lei n.º 270/2002, de 2 de Dezembro, na redacção dos Decretos-Leis n.os 127/2006, de 4 de Julho, 242-A/2006, de 29 de Dezembro, e 392-B/2007, de 28 de Dezembro, é p -/
theorem Spent_21835 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 26-A/2008 art. 3 (decreto): 1 - Mantém-se a consignação da receita do IVA equivalente a dois pontos percentuais da respectiva taxa, um para a Segurança Social e outro para a Caixa Geral de Aposentações, I. P. 2 - A consignação da receita referida n -/
theorem Spent_21836 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings