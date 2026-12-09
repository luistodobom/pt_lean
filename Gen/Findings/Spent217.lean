import PtLaw.Basic
import Gen.Acts.S217
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 91/1970 art. 1 (decreto): Os concursos para provimento de lugares de terceiro-oficial e de lugares correspondentes às actuais categorias de escriturário-dactilógrafo, realizados até 31 de Dezembro de 1969, mantêm a sua validade até à caducidade d -/
theorem Spent_19813 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 103/1970 art. 4 (decreto): 1. A Caixa Nacional de Pensões assume o encargo com a concessão dos benefícios de invalidez, velhice e morte respeitantes aos beneficiários da Caixa de Previdência e Abono de Família dos Ferroviários sujeitos aos regulam -/
theorem Spent_19814 : dateBefore 31 10 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings