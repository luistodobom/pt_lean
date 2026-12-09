import PtLaw.Basic
import Gen.Acts.S745
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 239/2007 art. 1 (decreto): Com a presente portaria é alterado o artigo 52.º da Portaria n.º 1230/2006, de 15 de Novembro, o qual passa a ter a seguinte redacção: "Artigo 52.º Norma transitória 1 - ... 2 - ... 3 - Excepcionalmente, para o ano de 20 -/
theorem Spent_21782 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 7/2007/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Vice-Presidente do Governo Regional, poderão ser constituídos fundos de maneio por conta das dotações inscrita -/
theorem Spent_21783 : dateBefore 31 1 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 300-A/2007 art. 13 (decreto): No ano de 2007, os prazos fixados no n.º 1 do artigo 5.º e no n.º 6 do artigo 9.º não se aplicam, devendo os titulares de autorização de AIM, ou os seus representantes legais, apresentar, em simultâneo à DGE e ao INFARME -/
theorem Spent_21784 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 81/2007 art. 12 (decreto): 1 - Até 31 de Dezembro de 2007 mantém-se em vigor o n.º 2 do artigo 11.º do Decreto-Lei n.º 47/2005, de 24 de Fevereiro, relativo ao número de dirigentes da DGCI. 2 - Até à redefinição e efectiva produção de efeitos da e -/
theorem Spent_21787 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings