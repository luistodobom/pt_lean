import PtLaw.Basic
import Gen.Acts.S328
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 217/1977 art. 56 (decreto): ... § único. O pessoal anteriormente assalariado que, por força do disposto na Portaria n.º 279/76, de 3 de Maio, passou a fazer parte das lotações das corporações e secções locais poderá manter-se ao serviço activo entr -/
theorem Spent_20346 : dateBefore 29 3 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 169-A/1977 art. 1 (decreto): 2. O disposto no número anterior aplica-se aos concursos para os estágios pedagógicos dos ensinos preparatório e secundário a realizar no ano de 1977. -/
theorem Spent_20347 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 172/1977 art. 9 (decreto): Os emigrantes que, nos temos do Decreto-Lei n.º 43529, de 9 de Março de 1961, detenham automóveis na situação de ilegalidade deverão, dentro de trinta dias a contar da data da entrada em vigor do presente diploma, submet -/
theorem Spent_20348 : dateBefore 9 3 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 26/1977 art. 1 (decreto): 1. Fica o Governo autorizado a emitir, através do Ministro das Finanças, um empréstimo interno até ao montante de 4 milhões de contos. 2. O produto da emissão do empréstimo destinar-se-á a solver os compromissos assumido -/
theorem Spent_20350 : dateBefore 21 5 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings