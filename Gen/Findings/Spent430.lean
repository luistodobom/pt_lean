import PtLaw.Basic
import Gen.Acts.S430
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 235-F/1983 art. 27 (decreto): 2 - A infracção ao disposto neste artigo será punida com multa igual à despesa total efectuada durante o exercício quando esse montante ultrapasse 1% da facturação total da empresa no mesmo período ou o máximo de 1000000 -/
theorem Spent_20688 : dateBefore 26 5 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 253/1983 art. 1 (decreto): As facilidades de pagamento e os benefícios fiscais estabelecidos no artigo 1.º do Decreto-Lei n.º 8/83, de 15 de Janeiro, são extensivos às dívidas por impostos ou contribuições referentes a obrigações fiscais nascidas  -/
theorem Spent_20689 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings