import PtLaw.Basic
import Gen.Acts.S598
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 563/1995 art. 25 (decreto): As entidades responsáveis pela colocação no mercado nacional de produtos fitofarmacêuticos são obrigadas a enviar ao IPPAA em nome individual ou através das suas associações, até 30 de Maio de cada ano, os dados relativo -/
theorem Spent_21272 : dateBefore 11 5 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 146/1995 art. 21 (decreto): 1 - Relativamente às obrigações constituídas depois de 1 de Janeiro de 1989, a sociedade desportiva é responsável perante os credores do clube pela diminuição da garantia patrimonial que vier a resultar da transferência  -/
theorem Spent_21273 : dateBefore 1 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 662/1995 art. 87-A (anexo2): 1 - O n.º 2 do artigo 26.º não se aplica às candidaturas apresentadas até 31 de Dezembro de 1993 ao abrigo da Portaria n.º 1110/92, quando se trate das OA que reúnam condições de elegibilidade previstas nos Regulamentos  -/
theorem Spent_21274 : dateBefore 2 6 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings