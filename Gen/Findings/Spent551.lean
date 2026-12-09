import PtLaw.Basic
import Gen.Acts.S551
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 43/1991 art. 4 (decreto): 1 - Os funcionários que tenham mudado de categoria desde 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma. 2 - No -/
theorem Spent_21030 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 315/1991 art. 3 (decreto): 1 - São revogadas as bases e as cláusulas que constituem os anexos I e II do Decreto-Lei n.º 458/85, de 30 de Outubro, com excepção da base XXIII, sem prejuízo do disposto na base XIII constante do anexo I. 2 - O emprést -/
theorem Spent_21031 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 45/1991 art. 5 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma.  -/
theorem Spent_21032 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 52/1991 art. 165 (decreto): 1 - A presente Convenção está aberta até 5 de Abril de 1974 à assinatura dos Estados que participaram na conferência intergovernamental para a instituição de um sistema europeu de concessão de patentes ou que foram infor -/
theorem Spent_21033 : dateBefore 5 4 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 328/1991 art. 3 (decreto): Os militares que tenham participado no Fundo de Pensões dos Militares das Forças Armadas e tenham desistido antes da data de publicação do presente diploma são reembolsados das contribuições que tenham sido descontadas a -/
theorem Spent_21034 : dateBefore 27 8 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 29/1991 art. 26 (decreto): A presente Convenção está aberta, desde o dia 20 de Dezembro de 1988 até ao dia 28 de Fevereiro de 1989, no Centro das Nações Unidas em Viena e, em seguida, até ao dia 20 de Dezembro de 1989, na sede das Nações Unidas em -/
theorem Spent_21035 : dateBefore 20 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 334/1991 art. 16 (decreto): 1 - Até à aprovação da regulamentação prevista no presente diploma mantêm-se os regulamentos actualmente em vigor. 2 - A aprovação dos novos regulamentos deve ser feita no prazo de 90 dias. Visto e aprovado em Conselho d -/
theorem Spent_21036 : dateBefore 27 8 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings