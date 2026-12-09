import PtLaw.Basic
import Gen.Acts.S689
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 66/2002 art. 1 (decreto): 1 - É prorrogado até 31 de Dezembro de 2002 o período de funcionamento em regime de instalação da Escola Superior de Gestão de Idanha-a-Nova, do Instituto Politécnico de Castelo Branco. 2 - É prorrogado até 31 de Dezembr -/
theorem Spent_21595 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 5/2002/M art. 1 (decreto): O artigo 5.º do Decreto Legislativo Regional n.º 14/99/M, de 24 de Abril, na redacção dada pelo Decreto Legislativo Regional n.º 1/2001/M, de 14 de Fevereiro, passa a ter a seguinte redacção: «Artigo 5.º Vigência O acrés -/
theorem Spent_21596 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 88/2002 art. 1 (decreto): O artigo 4.º do Decreto-Lei n.º 41-A/99, de 9 de Fevereiro, passa a ter a seguinte redacção: "Artigo 4.º [...] Até 31 de Dezembro de 2003 aplica-se ao IIES, no âmbito das aquisições de bens e serviços de informática dire -/
theorem Spent_21597 : dateBefore 31 12 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings