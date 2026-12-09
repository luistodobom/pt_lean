import PtLaw.Basic
import Gen.Acts.S759
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 30/2007 art. 2 (decreto): 1 - É concedido ao município de Vila Franca de Xira, nos termos do disposto no n.º 1 do artigo 27.º do Decreto-Lei n.º 794/76, de 5 de Novembro, e legislação complementar, o direito de preferência nas transmissões a títu -/
theorem Spent_21809 : dateBefore 31 5 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1516/2007 art. 1 (decreto): Com a presente portaria, é alterado o artigo 9.º da Portaria n.º 111/2007, de 24 de Janeiro, o qual passa a ter a seguinte redacção: "Artigo 9.º Duração do Programa O Programa decorre até 31 de Maio de 2008, devendo as a -/
theorem Spent_21810 : dateBefore 31 5 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings