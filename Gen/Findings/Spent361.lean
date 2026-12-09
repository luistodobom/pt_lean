import PtLaw.Basic
import Gen.Acts.S361
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 149/1979 art. 1 (decreto): 1 - As atribuições e competências das comissões venatórias definidas no Decreto n.º 47847, de 14 de Agosto de 1967, passam a ser exercidas pela Direcção-Geral do Ordenamento e Gestão Florestal (DGOGF). 2 - As comissões v -/
theorem Spent_20457 : dateBefore 14 8 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 149/1979 art. 8 (decreto): 1 - É extinto, a partir de 31 de Dezembro do corrente ano, o Fundo Especial de Caça e Pesca, passando as suas receitas a constituir receita própria da Direcção-Geral do Ordenamento e Gestão Florestal, bem como o saldo de -/
theorem Spent_20458 : dateBefore 1 1 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 160/1979 art. 14 (decreto): Os encargos resultantes da execução do presente diploma durante o ano de 1979 serão satisfeitos por conta de dotação inscrita no orçamento do Gabinete do Secretário de Estado da Administração Pública e ainda através de s -/
theorem Spent_20459 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 167/1979 art. 3 (decreto): No prazo máximo de sessenta dias a partir da publicação do presente diploma serão aprovados superiormente o plano de ordenamento preliminar e o respectivo regulamento, os quais vigorarão até à conclusão e aprovação do pl -/
theorem Spent_20460 : dateBefore 11 5 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47/1979 art. 16 (decreto): O presente Acordo entrará em vigor provisoriamente na data da sua assinatura e definitivamente na data da troca de notas, confirmando a sua aprovação em conformidade com os requisitos constitucionais de ambos os países e -/
theorem Spent_20461 : dateBefore 26 1 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings