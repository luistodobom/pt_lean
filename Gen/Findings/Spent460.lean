import PtLaw.Basic
import Gen.Acts.S460
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 180/1985 art. 11 (decreto): Até à data do vencimento dos primeiros juros, a Junta do Crédito Público entregará a cada uma das instituições de crédito que tenham participado na colocação uma ordem de pagamento da importância correspondente aos juros -/
theorem Spent_20790 : dateBefore 10 1 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 352-B/1985 art. 10 (decreto): ... d) Titular de prova de aferição realizada nos anos de 1982-1983 ou 1983-1984, sem prejuízo do disposto nos n.os 2 e 3 do artigo 27.º -/
theorem Spent_20791 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 11/1985 art. 9 (decreto): 1 - As promoções do pessoal do quadro da Assembleia da República, durante o ano de 1984, a que o Tribunal de Contas tenha recusado o visto produzem todos os efeitos legais, designadamente em matéria de vencimentos e anti -/
theorem Spent_20792 : dateBefore 31 12 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 12/1985/A art. 7 (decreto): 1 - Os fundos permanentes a constituir no ano de 1985 ficam dispensados da autorização do Secretário Regional das Finanças desde que, em relação ao ano transacto, o responsável pelo fundo seja o mesmo e a importância em  -/
theorem Spent_20793 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings