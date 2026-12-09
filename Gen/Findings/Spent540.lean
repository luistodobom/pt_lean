import PtLaw.Basic
import Gen.Acts.S540
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 408/1990 art. 3 (decreto): 1 - Os militares que, no período de 1 de Outubro a 31 de Dezembro de 1989, adquirissem o direito a uma diuturnidade, de acordo com as regras do regime remuneratório anterior, e que, em consequência, viessem a auferir um  -/
theorem Spent_20993 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 1/1991/A art. 10 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional das Finanças e Planeamento, poderão ser constituídos fundos de maneio, por conta das dotaç -/
theorem Spent_20994 : dateBefore 31 1 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings