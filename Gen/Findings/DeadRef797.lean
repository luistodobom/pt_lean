import PtLaw.Basic
import Gen.Acts.S751
import Gen.Acts.S793
import Gen.Acts.S797
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 220/2010 art. 4 (decreto):  % da receita global, que constitui receita da ASST, nos termos da alínea a) do artigo 15.º do Decreto Regulamentar n.º 67/2007, de 29 de Maio. 2 - Cabe à ASST fazer a ent -/
theorem DeadRef_15392 : citesRevoked a247406 "decreto" "4" a238138 { act := "DR 67/2007", art := "15", sub := "a", ctx := "" } := by decide +kernel

/-- DLR 5/2010/M art. 1 (decreto): O valor da retribuição mínima mensal garantida estabelecida no artigo 1.º do Decreto-Lei n.º 5/2010, de 15 de Janeiro, acrescido de complemento regional, -/
theorem DeadRef_15393 : citesRevoked a247411 "decreto" "1" a246821 { act := "DL 5/2010", art := "1", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings