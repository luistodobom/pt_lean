import PtLaw.Basic
import Gen.Acts.S977
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 24/2025 art. 3 (decreto): As entidades responsáveis pelos parques e zonas de estacionamento, incluindo as autarquias locais, devem cumprir o disposto no n.º 3 do artigo 70.º do Código da Estrada, na redação dada pela presente lei, até 31 de dezem -/
theorem Spent_22850 : dateBefore 31 12 2025 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings