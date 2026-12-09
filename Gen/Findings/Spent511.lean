import PtLaw.Basic
import Gen.Acts.S511
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 378/1988 art. 6 (decreto): 1 - As propostas são apresentadas às instituições de crédito até 31 de Janeiro de 1989, devendo a decisão de crédito ser tomada até 31 de Março do mesmo ano e comunicada ao IFADAP até 30 de Abril de 1989. 2 - A contrataç -/
theorem Spent_20912 : dateBefore 30 9 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 389/1988 art. 22 (decreto): 2 - Para efeitos do preceituado no número anterior, os conselhos científicos, quando for caso disso, remeterão as respectivas propostas de planos de estudo à Direcção-Geral do Ensino Superior até 31 de Janeiro de 1989. 3 -/
theorem Spent_20913 : dateBefore 31 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings