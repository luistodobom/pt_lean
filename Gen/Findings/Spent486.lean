import PtLaw.Basic
import Gen.Acts.S486
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 41/1986/A art. 9 (decreto): 1 - Os serviços dotados de autonomia administrativa e de autonomia administrativa e financeira deverão, até 14 de Fevereiro de 1988, repor nos cofres da RAA os saldos das importâncias recebidas, quer directa, quer indire -/
theorem Spent_20863 : dateBefore 14 2 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1/1987/M art. 1 (decreto): a) Até 30 de Abril de 1987 e até 30 de Abril de 1990, os contemplados na alínea a) do artigo 1.º, respectivamente; b) Até 30 de Abril de 1992, o contemplado na alínea b) do artigo 1.º -/
theorem Spent_20864 : dateBefore 30 4 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings