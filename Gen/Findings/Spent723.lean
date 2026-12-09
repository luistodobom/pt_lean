import PtLaw.Basic
import Gen.Acts.S723
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 50/2005 art. 44 (decreto): Os equipamentos de trabalho destinados a trabalhos em altura devem satisfazer os requisitos mínimos constantes dos artigos 36.º a 42.º até 31 de Dezembro de 2005 ou, no caso de microempresa ou pequena empresa, até 19 de  -/
theorem Spent_21704 : dateBefore 19 7 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 9/2005 art. 34 (decreto): A presente Convenção ficará aberta à assinatura de todos os Estados e das organizações de integração económica regional de 21 de Maio de 1997 até 20 de Maio de 2000 na sede da Organização das Nações Unidas, em Nova Iorqu -/
theorem Spent_21705 : dateBefore 20 5 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 55/2005 art. 3 (decreto): Os produtos não conformes com o presente diploma que tiverem sido colocados no mercado ou rotulados antes de 1 de Abril de 2005 podem ser comercializados até ao esgotamento das suas existências. -/
theorem Spent_21706 : dateBefore 1 4 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 57/2005 art. 12 (decreto): Assumem as competências de serviços processadores, durante o ano de 2005, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilística,  -/
theorem Spent_21707 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings