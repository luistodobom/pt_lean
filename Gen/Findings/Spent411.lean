import PtLaw.Basic
import Gen.Acts.S411
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 18/1982/A art. 8 (decreto): 1 - Os fundos permanentes a constituir no ano de 1982 ficam dispensados da autorização do Secretário Regional das Finanças desde que, em relação ao ano transacto, o responsável pelo fundo seja o mesmo e a importância em  -/
theorem Spent_20644 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 146/1982 art. 46 (decreto): 2 - O disposto no número anterior aplicar-se-á igualmente aos condenados em penas militares que, durante a execução destas, vierem a ter baixa de serviço e a perder a sua qualidade de militares, seja qual for a respectiv -/
theorem Spent_20645 : dateBefore 7 4 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings