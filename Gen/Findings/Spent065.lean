import PtLaw.Basic
import Gen.Acts.S065
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 142-B/2012 art. 10 (corpo): 1 - O sistema de requisição de transportes não urgente de doentes dos serviços e estabelecimentos do SNS é gerido centralizadamente a nível regional pelas Administrações Regionais de Saúde.2 - As Administrações Regionai -/
theorem Spent_18298 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 300/2012 art. 3 (decreto): 1 - Os pagamentos com bonificações de juros ocorrem durante o ano de 2013. 2 - Os pagamentos com bonificações de juros que não sejam realizados no prazo referido no número anterior transitam para o ano subsequente. -/
theorem Spent_18299 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings