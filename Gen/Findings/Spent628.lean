import PtLaw.Basic
import Gen.Acts.S628
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 304/1997 art. 2 (decreto): Caso, para o ano lectivo de 1997-1998, a instituição não proceda, até ao dia 15 de Novembro de 1997, à fixação a que se refere o artigo anterior, ao pagamento de propinas é aplicável o seguinte regime: a) Efectua-se em t -/
theorem Spent_21378 : dateBefore 15 5 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 307/1997 art. 11 (decreto): A revisão a que se refere o artigo anterior pode ser adiada até às datas referidas nas alíneas seguintes em relação: a) À fixação da idade de pensão de velhice e às consequências da mesma decorrentes para outras prestaçõ -/
theorem Spent_21379 : dateBefore 1 1 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings