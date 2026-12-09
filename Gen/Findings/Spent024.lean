import PtLaw.Basic
import Gen.Acts.S024
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 103/2006 art. 4 (decreto): O facto gerador da taxa de regulação e supervisão gera-se, no ano de 2006, no dia 30 de Junho, sendo a taxa aplicável reduzida a 50% e o respectivo montante pago numa única prestação, a cobrar em Julho de 2006. -/
theorem Spent_17648 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 110/2007 art. 72 (decreto): Os planos de emergência destinados à luta contra a gripe aviária aprovados nos termos do Decreto-Lei n.º 175/93, e da Portaria n.º 499/93, ambos de 12 de Maio, vigentes em 1 de Julho de 2006, continuam a ser aplicáveis a -/
theorem Spent_17649 : dateBefore 1 7 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings