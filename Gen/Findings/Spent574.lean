import PtLaw.Basic
import Gen.Acts.S574
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 10/1993/A art. 4 (decreto): Os empréstimos a realizar pelo Governo devem subordinar-se às seguintes condições gerais: a) Serem empréstimos amortizáveis a colocar junto das instituições financeiras, incluindo o Banco de Portugal, ou outras entidades -/
theorem Spent_21143 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 260/1993 art. 36 (decreto): As nomeações em comissão de serviço, efectuadas no Centro Regional de Segurança Social de Lisboa, durante o período de instalação, antes da aprovação do mapa de pessoal por despacho dos Secretários de Estado da Administr -/
theorem Spent_21144 : dateBefore 30 10 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 261/1993 art. 5 (decreto): Os trabalhadores subordinados e autónomos que, à data da entrada em vigor do presente diploma, estejam no exercício de actividades paramédicas podem permanecer na mesma situação, com salvaguarda das situações jurídicas c -/
theorem Spent_21145 : dateBefore 11 7 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 52-A/1993 art. 13 (anexo): 1 - As propostas a apresentar no âmbito do presente concurso têm de ser entregues na sede da IPE, na Avenida de Júlio Dinis, 11, 5.º, Lisboa, até às 17 horas do dia 4 de Outubro de 1993. 2 - Contra a entrega da proposta  -/
theorem Spent_21146 : dateBefore 4 10 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings