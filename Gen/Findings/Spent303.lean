import PtLaw.Basic
import Gen.Acts.S303
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 81/1976 art. 3 (decreto): Para efeitos da determinação da taxa do imposto em função da antiguidade, dos veículos, nos termos dos n.os 2 e 3 do artigo 8.º do Regulamento, os automóveis que no ano de 1975 se encontravam já abrangidos no 3.º escalão -/
theorem Spent_20263 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 91/1976 art. 2 (decreto): Pode o Ministro das Finanças, por simples despacho, preencher, a título provisório e durante o tempo que durar o impedimento, os lugares dos juízes do Tribunal de Contas que, por mais de um mês, se não encontrarem em efe -/
theorem Spent_20265 : dateBefore 21 1 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings