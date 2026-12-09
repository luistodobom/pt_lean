import PtLaw.Basic
import Gen.Acts.S428
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 185/1983 art. único (decreto): O prazo previsto no n.º 1 do artigo 3.º do Decreto-Lei n.º 43/82, de 8 de Fevereiro, na redacção que foi dada pelo artigo único do Decreto-Lei n.º 204/82, de 22 de Maio, é prorrogado até ao dia 30 de Setembro de 1983. Vi -/
theorem Spent_20685 : dateBefore 30 9 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings