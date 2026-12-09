import PtLaw.Basic
import Gen.Acts.S839
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 297-A/2012 art. 3 (decreto): 1 - A declaração modelo n.º 43 deve ser enviada até ao final do mês de fevereiro de cada ano, relativamente às prestações sociais pagas no ano anterior. 2 - A declaração modelo n.º 43 relativa às prestações sociais pagas -/
theorem Spent_22072 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 222/2012 art. 2 (decreto): O artigo 4.º do Decreto-Lei n.º 85/2012, de 5 de abril, passa a ter a seguinte redação: "Artigo 4.º [...] 1 - Os protocolos celebrados ao abrigo do Decreto-Lei n.º 161/2002, de 10 de julho, mantêm-se em vigor, até à cele -/
theorem Spent_22073 : dateBefore 31 10 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 224/2012 art. 2 (decreto): O período de suspensão da vigência do n.º 1 do artigo 15.º do Decreto-Lei n.º 117/2010, de 25 de outubro, previsto no artigo 3.º do Decreto-Lei n.º 6/2012, de 17 de janeiro, é prorrogado até 1 de julho de 2014. Visto e a -/
theorem Spent_22074 : dateBefore 1 7 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings