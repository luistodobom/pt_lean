import PtLaw.Basic
import Gen.Acts.S815
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1172/2010 art. 1 (decreto): Os preços de construção da habitação, por metro quadrado de área útil, para vigorarem durante o ano de 2011 são: a) Para a zona I - (euro) 743,70; b) Para a zona II - (euro) 650,10; c) Para a zona III - (euro) 588,98. -/
theorem Spent_21991 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1173/2010 art. 6 (decreto): 1 - Pelo fornecimento de cada placa identificativa, obrigatória ou adicional, é devida ao Turismo de Portugal, I. P., a quantia de (euro) 40, a que acresce o IVA. 2 - O preço das placas é automaticamente actualizado a 1  -/
theorem Spent_21992 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings