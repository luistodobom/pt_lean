import PtLaw.Basic
import Gen.Acts.S082
import Gen.Acts.S100
import Gen.Acts.S206
import Gen.Acts.S216
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 30/1970 art. 25 (decreto): Continuam em vigor o artigo 22.º do Decreto-Lei n.º 49031, de 27 de Maio de 1969, o artigo 20.º do Decreto-Lei n -/
theorem DeadRef_4202 : citesRevoked a102330 "decreto" "25" a100762 { act := "DL 49031/1969", art := "22", sub := "", ctx := "" } := by decide +kernel

/-- DL 31/1970 art. único (decreto): a) Arquivo Geral da Marinha, a que se refere o artigo 3.º do Decreto-Lei n.º 42840, de 10 de Fevereiro de 1960; b) Biblioteca Central da  -/
theorem DeadRef_4203 : citesRevoked a102332 "decreto" "único" a80666 { act := "DL 42840/1960", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- DL 31/1970 art. único (decreto): 2840, de 10 de Fevereiro de 1960; b) Biblioteca Central da Marinha, referido no artigo 3.º do Decreto-Lei n.º 42841, de 10 de Fevereiro de 1960; c) Escola Náutica, mencio -/
theorem DeadRef_4204 : citesRevoked a102332 "decreto" "único" a80667 { act := "DL 42841/1960", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 34/1970 art. único (decreto): 0.º, o corpo do artigo 14.º, o artigo 15.º, o corpo do artigo 16.º e o corpo do artigo 17.º do Decreto n.º 43711, de 24 de Maio de 1961, tomam a redacção seguinte: -/
theorem DeadRef_4205 : citesRevoked a102371 "decreto" "único" a83533 { act := "Decreto 43711/1961", art := "17", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings