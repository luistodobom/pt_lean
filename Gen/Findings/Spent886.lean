import PtLaw.Basic
import Gen.Acts.S886
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 37/2016/M art. 2 (decreto): Sem prejuízo do disposto no artigo 10.º da Lei n.º 52/2015, de 9 de junho, os títulos de concessão indicados no disposto do n.º 4 do artigo 9.º da referida lei mantêm-se em vigor até 31 de dezembro de 2017, salvo se a au -/
theorem Spent_22274 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 37/2016/M art. 4 (decreto): Para efeitos do disposto no artigo 13.º da Lei n.º 52/2015, de 9 de junho, o pagamento de compensações por obrigações de serviço público relativas ao serviço público de transporte de passageiros no ano de 2016 e seguinte -/
theorem Spent_22275 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 50/2016 art. 1 (decreto): O presente decreto-lei procede à primeira alteração ao Decreto-Lei n.º 90/2012, de 11 de abril, transpondo para a ordem jurídica interna a Diretiva 2014/99/UE, da Comissão, de 21 de outubro de 2014, que altera, tendo em  -/
theorem Spent_22276 : dateBefore 21 10 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings