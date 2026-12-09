import PtLaw.Basic
import Gen.Acts.S735
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 110/2006 art. 1 (decreto): São transitoriamente beneficiários dos Serviços Sociais do Ministério da Justiça, apenas para efeitos da acção social complementar e até à reestruturação daqueles serviços e à criação dos Serviços Sociais da Administraçã -/
theorem Spent_21750 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 46/2006 art. 28 (anexo): A presente Convenção está aberta à assinatura por todos os Estados até 17 de Janeiro de 2007 na sede das Nações Unidas, em Nova Iorque. -/
theorem Spent_21751 : dateBefore 17 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings