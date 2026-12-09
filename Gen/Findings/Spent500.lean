import PtLaw.Basic
import Gen.Acts.S500
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 3/1988/A art. 11 (decreto): 1 - Em casos de reconhecida necessidade, e sob proposta do secretário regional da tutela, por despacho do Secretário Regional das Finanças, poderão ser constituídos fundos de maneio em conta das dotações orçamentais insc -/
theorem Spent_20891 : dateBefore 31 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings