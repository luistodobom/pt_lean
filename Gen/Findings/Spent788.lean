import PtLaw.Basic
import Gen.Acts.S788
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 223/2009 art. 1 (decreto): O artigo 9.º do Decreto-Lei n.º 18/2008, de 29 de Janeiro, passa a ter a seguinte redacção: "Artigo 9.º [...] 1 - Até 31 de Outubro de 2009, a entidade adjudicante pode fixar, no programa do procedimento, que os document -/
theorem Spent_21924 : dateBefore 31 10 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 226/2009 art. 2 (decreto): 1 - Os Censos 2011 realizam-se em todo o território nacional, durante o ano de 2011, e abrangem a totalidade da população, dos alojamentos destinados à habitação e dos edifícios que contenham, pelo menos, um alojamento.  -/
theorem Spent_21925 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 87/2009 art. 24 (decreto): O presente Protocolo está aberto à assinatura em Kiev (Ucrânia), de 21 a 23 de Maio de 2003, por ocasião da 5.ª Conferência Ministerial Ambiente para a Europa e, posteriormente, na sede das Nações Unidas, em Nova Iorque, -/
theorem Spent_21926 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1047/2009 art. 1 (decreto): O artigo 1.º da Portaria n.º 1016-A/2008, de 8 de Setembro, alterada pelas Portarias n.os 1551/2008, de 31 de Dezembro, e 668/2009, de 19 de Junho, passa a ter a seguinte redacção: "Artigo 1.º [...] 1 - ... 2 - ... 3 - . -/
theorem Spent_21927 : dateBefore 1 10 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings