import PtLaw.Basic
import Gen.Acts.S643
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 19-A/1998/A art. 11 (decreto): O Governo Regional concretizará no ano de 1999 as propostas legislativas necessárias a compensar os trabalhadores por conta de outrem pelos custos acrescidos gerados pela insularidade, especialmente os que, por auferirem -/
theorem Spent_21428 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 5/1999 art. 15 (decreto): A presente Convenção, feita em Oslo, Noruega, em 18 de Setembro de 1997, estará aberta à assinatura de todos os Estados em Otava, Canadá, de 3 a 4 de Dezembro de 1997, e na sede das Nações Unidas, em Nova Iorque, a parti -/
theorem Spent_21429 : dateBefore 5 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings