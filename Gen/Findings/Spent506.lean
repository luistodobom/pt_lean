import PtLaw.Basic
import Gen.Acts.S506
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Resolução 9/1988/A art. 3 (decreto): No ano de 1988 haverá um período suplementar para actualização do recenseamento no continente, regiões autónomas, território de Macau e estrangeiro, bem como para reformulação dos cadernos de recenseamento, o qual decorr -/
theorem Spent_20901 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Regional 9/1988/A art. 3 (decreto): No ano de 1988 haverá um período suplementar para actualização do recenseamento no continente, regiões autónomas, território de Macau e estrangeiro, bem como para reformulação dos cadernos de recenseamento, o qual decorr -/
theorem Spent_20902 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 78/1988 art. 1 (decreto): Fica o Governo autorizado a prorrogar até 31 de Dezembro de 1990 o prazo para a utilização do empréstimo de 1000 milhões de escudos à República Popular de Moçambique, autorizado pela Lei n.º 32/82, de 30 de Dezembro. -/
theorem Spent_20903 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings