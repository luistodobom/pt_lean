import PtLaw.Basic
import Gen.Acts.S355
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 161-B/1978 art. 4 (decreto): A despesa de que trata o presente diploma constitui no ano de 1978 encargo da verba inscrita no cap. 05, div. 01, NR 19.00, do orçamento do Estado-Maior-General das Forças Armadas (orçamento suplementar de Defesa) e nos  -/
theorem Spent_20438 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 161-D/1978 art. 3 (decreto): Os encargos a liquidar no ano económico corrente serão suportados pelas disponibilidades existentes na dotação do cap. 05, divisão 01, n.º 19.00, do orçamento do Estado-Maior-General das Forças Armadas, e no ano de 1979, -/
theorem Spent_20439 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 451/1978 art. 3 (decreto): a) Os funcionários que à data da integração habitem em casa do Estado ou pelo Estado arrendada, mediante o pagamento da renda calculada segundo as instruções publicadas no Diário do Governo, 2.ª série, n.º 305, de 31 de  -/
theorem Spent_20440 : dateBefore 31 12 1956 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 451/1978 art. 8 (decreto): 2 - Todos os encargos assumidos até 31 de Dezembro de 1978 que por motivos imprevistos devidamente justificados não puderem ser liquidados e pagos nos prazos legais previstos para encerramento de contas sê-lo-ão por verb -/
theorem Spent_20441 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings