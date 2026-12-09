import PtLaw.Basic
import Gen.Acts.S306
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 213/1976 art. único (decreto): É prorrogado até 31 de Dezembro de 1976 o prazo de vigência do Decreto-Lei n.º 46183, de 8 de Fevereiro de 1965, em relação aos produtos incluídos nos n.os 3 e 4 da lista a ele anexa, aplicando-se o disposto neste artigo -/
theorem Spent_20270 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 217/1976 art. 4 (decreto): 1. As dívidas constantes de processos de execuções fiscais instaurados até 31 de Dezembro de 1970, de valor não superior a 300$00 e que não gozem de qualquer privilégio ou garantia real, podem ser julgadas em falhas desd -/
theorem Spent_20271 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 225-G/1976 art. 1 (decreto): 1. É prorrogada até 31 de Dezembro de 1976, inclusive, a vigência da sobretaxa de importação criada pelo Decreto-Lei n.º 271-A/75, de 31 de Maio, e mantida pelo Decreto-Lei n.º 758/75, de 31 de Dezembro. 2. As listas ane -/
theorem Spent_20272 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings