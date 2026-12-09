import PtLaw.Basic
import Gen.Acts.S537
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 311/1990 art. 1 (decreto): O valor das bases de incidência contributiva que, em relação a cada beneficiário do regime de segurança social dos trabalhadores independentes, se encontre em aplicação em 30 de Junho de 1990 por força do disposto no Dec -/
theorem Spent_20985 : dateBefore 30 6 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 321-B/1990 art. 7 (decreto): Os contratos de arrendamento transmitidos por força do artigo 85.º do Regime do Arrendamento Urbano, e a que se aplique o regime de renda condicionada, nos termos do artigo 87.º, mantêm até 31 de Outubro de 1993 o montan -/
theorem Spent_20986 : dateBefore 31 10 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings