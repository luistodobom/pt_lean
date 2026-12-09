import PtLaw.Basic
import Gen.Acts.S781
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 493-A/2009 art. 6 (decreto): 1 - As instituições de crédito beneficiárias das operações de capitalização objecto da presente portaria devem reforçar, até 31 de Dezembro de 2009, os respectivos rácios de adequação de fundos próprios de base (rácio ti -/
theorem Spent_21894 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 539/2009 art. 1 (decreto): 1 - A partir da data de entrada em vigor da presente portaria e até 15 de Junho de 2009, é admitida a apresentação de novas candidaturas a qualquer dos regimes de apoio financeiro estabelecidos pelo Regulamento da Compon -/
theorem Spent_21895 : dateBefore 15 6 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings