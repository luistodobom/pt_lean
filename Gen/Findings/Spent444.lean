import PtLaw.Basic
import Gen.Acts.S444
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 135/1984 art. 3 (decreto): Poderão ser prorrogados até 30 de Junho de 1984 os prazos fixados no § 3.º do artigo 44.º do Código da Contribuição Industrial e na alínea a) do n.º 3 do artigo 21.º do Decreto-Lei n.º 74/74, de 28 de Fevereiro, relativa -/
theorem Spent_20746 : dateBefore 30 6 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 135/1984 art. 7 (decreto): 1 - O imposto de transacções devido pelos contribuintes a que se refere o artigo 1.º deste diploma, relativamente às transacções efectuadas desde 1 de Agosto de 1983 até 30 de Setembro de 1984, inclusive, poderá ser entr -/
theorem Spent_20747 : dateBefore 30 9 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 135/1984 art. 9 (decreto): Quando, simultaneamente com os elementos referidos no artigo 75.º do citado Código, se tenha verificado o desaparecimento ou inutilização das facturas ou elementos equivalentes com liquidação do imposto respeitaste a tra -/
theorem Spent_20748 : dateBefore 30 11 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 135/1984 art. 11 (decreto): 1 - Sem prejuízo do disposto nos artigos anteriores, poderão ser prorrogados até 30 de Junho de 1984 todos os prazos de cobrança à boca do cofre que, nos termos da legislação em vigor e relativamente aos contribuintes re -/
theorem Spent_20749 : dateBefore 30 6 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 135/1984 art. 13 (decreto): Poderão ser prorrogados até 30 de Junho de 1984 os prazos em que os contribuintes abrangidos por este diploma podem ainda apresentar reclamações administrativas e graciosas, impugnações judiciais, recursos contenciosos e -/
theorem Spent_20750 : dateBefore 30 6 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings