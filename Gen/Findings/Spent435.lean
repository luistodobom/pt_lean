import PtLaw.Basic
import Gen.Acts.S435
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 8/1983 art. 63 (decreto): 1 - Este Acordo está à guarda do Secretário-Geral das Nações Unidas (a partir de agora chamado o «Depositário») e ficará patente até 31 de Dezembro de 1963 para assinatura por parte dos Governos dos Estados cujos nomes s -/
theorem Spent_20702 : dateBefore 31 12 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 909/1983 art. 1 (decreto): O Prémio Prof. Abílio Aires será atribuído anualmente ao aluno distinto da Faculdade de Ciências da Universidade do Porto mais classificado (por média aritmética) nas 2 disciplinas semestrais de Probabilidades e Estatíst -/
theorem Spent_20703 : dateBefore 21 9 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings