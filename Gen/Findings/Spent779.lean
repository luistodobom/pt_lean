import PtLaw.Basic
import Gen.Acts.S779
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 64/2009 art. 5 (decreto): O disposto no presente decreto-lei é aplicável às operações que sejam realizadas ao abrigo deste regime até 31 de Dezembro de 2009. Visto e aprovado em Conselho de Ministros de 19 de Fevereiro de 2009. - José Sócrates Ca -/
theorem Spent_21881 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 69-A/2009 art. 13 (decreto): Assumem as competências de serviços processadores, durante o ano de 2009, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilística,  -/
theorem Spent_21882 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 69-A/2009 art. 19 (decreto): 1 - Os procedimentos concursais no âmbito de carreiras que ainda não tenham sido objecto de extinção, de revisão ou de decisão de subsistência, designadamente as de regime especial e os corpos especiais, regem-se, até à  -/
theorem Spent_21883 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 69-A/2009 art. 34 (decreto): 1 - Durante o ano de 2009, os despachos a que se referem o n.º 2 do artigo 33.º do Decreto-Lei n.º 106/98, de 24 de Abril, o n.º 2 do artigo 2.º e o n.º 2 do artigo 5.º do Decreto-Lei n.º 192/95, de 28 de Julho, são da c -/
theorem Spent_21884 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 69-A/2009 art. 49 (decreto): A assunção de encargos durante o ano de 2009, nos termos do artigo 130.º da Lei n.º 64-A/2008, de 31 de Dezembro, depende de autorização do Ministro da Defesa Nacional. -/
theorem Spent_21885 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 69-A/2009 art. 80 (decreto): Durante o ano de 2009, os encargos com as despesas de saúde do pessoal que transitou para as autarquias locais, nos termos do Decreto-Lei n.º 144/2008, de 28 de Junho, continuam a ser suportados pela ADSE. -/
theorem Spent_21886 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 331-C/2009 art. 1 (decreto): São alterados os artigos 6.º e 7.º da Portaria n.º 165-C/2009, de 13 de Fevereiro, que passam a ter a seguinte redacção: "Artigo 6.º [. . .] As candidaturas serão apresentadas nas direcções regionais de agricultura e pes -/
theorem Spent_21887 : dateBefore 30 4 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings