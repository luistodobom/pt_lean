import PtLaw.Basic
import Gen.Acts.S877
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 305/2015 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2015, a emissão comemorativa da moeda corrente de ( -/
theorem Spent_22233 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 205/2015 art. 1 (decreto): O presente decreto-lei procede à primeira alteração ao Decreto-Lei n.º 57/2008, de 26 de março, que estabelece o regime jurídico aplicável às práticas comerciais desleais das empresas nas relações com os consumidores, oc -/
theorem Spent_22234 : dateBefore 11 5 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 322/2015 art. 5 (decreto): Os produtos rotulados até 1 de agosto de 2016, que não cumpram com as regras da presente portaria, podem ser comercializados até ao esgotamento das respetivas existências. -/
theorem Spent_22235 : dateBefore 1 8 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 328-B/2015 art. 6 (decreto): 1 - A dispensa do pagamento de contribuições prevista na presente portaria depende de requerimento a apresentar nos serviços competentes da segurança social, no período compreendido entre 1 e 19 de outubro de 2015. 2 - A -/
theorem Spent_22236 : dateBefore 19 10 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings