import PtLaw.Basic
import Gen.Acts.S058
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 809-A/1994 art. 55 (corpo): 1 - A título excepcional e até 31 de Outubro de 1999, são despesas elegíveis, abrangidas pelos regimes previstos nos artigos 6.º e 9.º, as despesas com a captação e retenção de água com vista ao abeberamento de gado, des -/
theorem Spent_18275 : dateBefore 31 10 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 533-F/2000 art. 18 (anexo): 1 - As candidaturas apresentadas no âmbito do anterior Quadro Comunitário de Apoio que não tenham sido objecto de decisão podem beneficiar das presentes ajudas, desde que reúnam as condições estabelecidas neste Regulamen -/
theorem Spent_18276 : dateBefore 19 11 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings