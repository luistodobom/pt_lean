import PtLaw.Basic
import Gen.Acts.S272
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 202/1974 art. 1 (decreto): Serão anuladas as penas disciplinares previstas nos n.os 1.º a 3.º do artigo 7.º, nos n.os 1.º a 4.º do artigo 15.º, nos n.os 1.º a 6.º do artigo 21.º, nos n.os 1.º a 9.º do artigo 22.º e nos n.os 1.º a 3.º dos artigos 3 -/
theorem Spent_20088 : dateBefore 25 4 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 202/1974 art. 4 (decreto): Se houver autos de reclamação ou de recurso pendentes à data da publicação deste decreto-lei, relativos a infracções cometidas até ao dia 25 de Abril de 1974, inclusive, a aplicação das medidas de clemência só poderá oco -/
theorem Spent_20089 : dateBefore 25 4 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings