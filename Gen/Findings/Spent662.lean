import PtLaw.Basic
import Gen.Acts.S662
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 26/2000 art. 30 (decreto): A presente Convenção terá a data de 14 de Maio de 1954 e ficará aberta até à data de 31 de Dezembro de 1954 para a assinatura de todos os Estados convidados à Conferência que se reuniu na Haia entre 21 de Abril e 14 de M -/
theorem Spent_21483 : dateBefore 31 12 1954 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 54-A/2000 art. 19 (decreto): 1 - A avaliação intercalar do QCA III e de cada uma das intervenções operacionais será realizada por avaliadores independentes sob a responsabilidade da comissão de gestão do QCA III e das autoridades de gestão competent -/
theorem Spent_21484 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings