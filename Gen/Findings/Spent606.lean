import PtLaw.Basic
import Gen.Acts.S606
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 92-A/1995 art. 3 (decreto): O artigo 5.º do Decreto-Lei n.º 215/89, de 1 de Julho, que aprova o Estatuto dos Benefícios Fiscais, passa a ter a seguinte redacção: Artigo 5.º Obrigações - Imposto sobre as sucessões e doações por avença Ficam isentas  -/
theorem Spent_21296 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 92-A/1995 art. 5 (decreto): O artigo 1.º do Decreto-Lei n.º 404/90, de 21 de Dezembro, com a redacção dada pelo Decreto-Lei n.º 143/94, de 24 de Maio, passa a ter a seguinte redacção: Artigo 1.º Às empresas que, até 31 de Dezembro de 1996, se reorg -/
theorem Spent_21297 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 10/1996 art. 1 (decreto): 1 - O regime de instalação do Hospital do Professor Doutor Fernando Fonseca é prorrogado até 31 de Dezembro de 1995. 2 - O disposto no número anterior reporta os seus efeitos a 8 de Outubro de 1994, considerando-se ratif -/
theorem Spent_21298 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings