import PtLaw.Basic
import Gen.Acts.S821
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 1/2011/M art. 1 (decreto): É fixado em (euro) 696,25, para valer no ano de 2011, o valor do metro quadrado padrão para efeitos da indústria de construção civil. -/
theorem Spent_22009 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 110-A/2011 art. 1 (decreto): O artigo 11.º da Portaria passa a ter a seguinte redacção: "Artigo 11.º O presente diploma entra em vigor no dia seguinte ao da sua publicação e vigora até 31 de Dezembro de 2013.» -/
theorem Spent_22010 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 111-A/2011 art. 3 (decreto): 1 - As sociedades comerciais que careçam da intervenção de revisor oficial de contas para efeitos da dedução de prejuízos fiscais a que se refere o n.º 11 do artigo 52.º do Código do IRC solicitam à Ordem dos Revisores O -/
theorem Spent_22011 : dateBefore 10 3 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings