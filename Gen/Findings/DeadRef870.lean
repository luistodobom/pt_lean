import PtLaw.Basic
import Gen.Acts.S016
import Gen.Acts.S062
import Gen.Acts.S577
import Gen.Acts.S870
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 157/2015 art. 12 (decreto): As entidades credenciadas no âmbito do artigo 11.º da Portaria n.º 985/2009, de 4 de setembro, consideram-se credenciadas para efe -/
theorem DeadRef_16522 : citesRevoked a258271 "decreto" "12" a4526 { act := "Portaria 985/2009", art := "11", sub := "", ctx := "" } := by decide +kernel

/-- DL 93/2015 art. 2 (decreto): abastecimento de água do sul do Grande Porto, criado pela alínea e) do n.º 3 do artigo 3.º do Decreto-Lei n.º 379/93, de 5 de novembro; b) Sistema multimunicipal de abast -/
theorem DeadRef_16523 : citesRevoked a258278 "decreto" "2" a189445 { act := "DL 379/1993", art := "3", sub := "n3/e", ctx := "" } := by decide +kernel

/-- DL 101-A/2015 art. 1 (decreto): reto Regulamentar n.º 3/2013, de 8 de maio; b) Aos abonos previstos no n.º 1 do artigo 61.º do Decreto-Lei n.º 40-A/98, de 27 de fevereiro, alterado pelos Decretos-Leis n. -/
theorem DeadRef_16524 : citesRevoked a258312 "decreto" "1" a1167 { act := "DL 40-A/1998", art := "61", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings