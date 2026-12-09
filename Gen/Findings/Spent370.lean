import PtLaw.Basic
import Gen.Acts.S370
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 548/1979 art. 21 (decreto): 1 - Os estudantes que nos anos de 1977 e 1978 se candidataram à matrícula no ensino superior e ficaram na situação de não colocados, não tendo nunca estado matriculados em estabelecimento de ensino superior, têm uma nota -/
theorem Spent_20504 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 433/1979 art. 10 (decreto): No decurso dos primeiros seis meses após a entrada em vigor do presente diploma, o pagamento das contribuições do regime geral, até ao montante de 500$00, poderá ser efectuado através das guias estampilhadas (modelo B) p -/
theorem Spent_20505 : dateBefore 29 12 1945 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 119/1979 art. 22 (decreto): O presente Acordo entrará em vigor, provisoriamente, na data da sua assinatura e, definitivamente, na data da troca de notas confirmando a sua aprovação em conformidade com os requisitos constitucionais de ambos os paíse -/
theorem Spent_20506 : dateBefore 6 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings