import PtLaw.Basic
import Gen.Acts.S357
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 34/1979 art. 3 (decreto): Na actualização das remunerações mínimas constantes de instrumentos de regulamentação colectiva publicados até 31 de Dezembro de 1977, bem como nos instrumentos de regulamentação colectiva para trabalhadores não abrangid -/
theorem Spent_20446 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 102/1979 art. 64 (decreto): a) Guindastes de via: Até 3 t de força máxima - 400$00. Até 6 t de força máxima - 500$00. Até 12 t de força máxima - 600$00. b)Guindastes automóveis: Até 1,5 t a 6 m - 300$00. Até 4,5 t a 6 m - 400$00. Até 8 t a 6 m - 50 -/
theorem Spent_20447 : dateBefore 14 2 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings