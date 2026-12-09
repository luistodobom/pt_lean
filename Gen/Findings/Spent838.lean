import PtLaw.Basic
import Gen.Acts.S838
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 21/2012/M art. 14 (decreto): 1 - As licenças de exploração das instalações a que este diploma respeita terão a duração até 20 anos. 2 - No caso de licenciamento de alterações de instalações detentoras de alvará concedido nos termos do Decreto n.º 29 -/
theorem Spent_22069 : dateBefore 1 10 1938 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 268-C/2012 art. 1 (decreto): A taxa de juro base dos certificados de aforro da série B fixada na Portaria n.º 73-B/2008, de 23 de janeiro, é acrescida de um prémio de 1,0 % (100 pontos base) a partir do próximo período de contagem de juros até 31 de -/
theorem Spent_22070 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 268-D/2012 art. 1 (decreto): A taxa de juro base em percentagem para os certificados de aforro da Série C, aprovada pela Portaria n.º 73-A/2008, de 23 de janeiro, na redação introduzida pela Portaria n.º 230-A/2009, de 27 de fevereiro, é acrescida d -/
theorem Spent_22071 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings