import PtLaw.Basic
import Gen.Acts.S609
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 6/1996/M art. 12 (decreto): No ano de 1996, a aquisição de veículos com motor destinados ao transporte de pessoas e bens, incluindo ambulâncias, pelos serviços da administração pública regional e pelas pessoas colectivas de utilidade pública admini -/
theorem Spent_21312 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 84-A/1996 art. 9 (decreto): 1 - As propostas serão apresentadas em dois exemplares e deverão ser entregues no Fundo de Turismo, Avenida de António Augusto de Aguiar, 122, 10.º, em Lisboa, até às 15 horas do dia 5 de Julho de 1996. 2 - Contra a entr -/
theorem Spent_21313 : dateBefore 5 7 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 8/1996/M art. único (decreto): «Artigo 4.º Todos os edifícios que não sejam clandestinos não concluídos na data da entrada em vigor do presente diploma e não abrangidos por uma deliberação válida de licenciamento de obras terão de estar concluídos até -/
theorem Spent_21314 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings