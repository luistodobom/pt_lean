import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S258
import Gen.Acts.S299
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 693/1975 art. 2 (decreto): 2352220$00 Capítulo 8.º, grupo 10, artigo 127.º-B "Fundo nos termos do n.º 2 do artigo 2.º do Decreto-Lei n.º 74/70, de 2 de Março» ... 3000000$00 Capítulo 15.º, artigo 1 -/
theorem DeadRef_4819 : citesRevoked a117865 "decreto" "2" a578 { act := "DL 74/1970", art := "2", sub := "n2", ctx := "" } := by decide +kernel

/-- DL 700/1975 art. único (decreto): rtida dos encargos com o auxílio pós-prisional e demais aplicações previstas no artigo 20.º do Decreto n.º 199/73, de 3 de Maio. Visto e aprovado em Conselho de Ministros. -/
theorem DeadRef_4820 : citesRevoked a117923 "decreto" "único" a110115 { act := "Decreto 199/1973", art := "20", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings