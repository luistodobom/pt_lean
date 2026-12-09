import PtLaw.Basic
import Gen.Acts.S375
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 528/1979 art. 7 (decreto): 2 - O capital citado no número anterior é constituído pelo somatório dos capitais estatutários das empresas fundidas, acrescido, se necessário, por verbas retiradas às respectivas reservas especiais. 3 - O Ministro das F -/
theorem Spent_20516 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 31/1979/A art. 8 (decreto): 1 - Os fundos permanentes a constituir no ano de 1980 carecem de autorização do Secretário Regional das Finanças. 2 - Em casos devidamente fundamentados, poderão ser constituídos fundos permanentes por importâncias super -/
theorem Spent_20518 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 721/1979 art. 1 (decreto): É autorizado o Laboratório Nacional de Engenharia Civil a celebrar contrato para a construção das novas instalações para a Divisão de Estradas e Aeródromos, durante os anos de 1979-1980, até à importância de 27586068$00. -/
theorem Spent_20519 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings