import PtLaw.Basic
import Gen.Acts.S017
import Gen.Acts.S023
import Gen.Acts.S859
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 90/2014 art. 8 (decreto): a a mobilidade elétrica aplica-se, com as necessárias adaptações, o disposto no artigo 47.º do Decreto-Lei n.º 172/2006, de 23 de agosto. 3 - Para além dos elementos refer -/
theorem DeadRef_16404 : citesRevoked a256708 "decreto" "8" a1631 { act := "DL 172/2006", art := "47", sub := "", ctx := "" } := by decide +kernel

/-- DL 90/2014 art. 8 (decreto): .º 172/2006, de 23 de agosto. 3 - Para além dos elementos referidos no n.º 2 do artigo 47.º do Decreto-Lei n.º 172/2006, de 23 de agosto, o pedido de registo deve ainda in -/
theorem DeadRef_16405 : citesRevoked a256708 "decreto" "8" a1631 { act := "DL 172/2006", art := "47", sub := "n2", ctx := "" } := by decide +kernel

/-- Portaria 140/2014 art. 7 (decreto):  recapitalização, conforme aplicável, pela instituição de crédito nos termos do artigo 248.º do Código dos Valores Mobiliários, ou ao anúncio emitido pelo membro do Governo -/
theorem DeadRef_16406 : citesRevoked a256858 "decreto" "7" a1265 { act := "DL 486/1999", art := "248", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 140/2014 art. 7 (decreto): omissão do Mercado de Valores Mobiliários da informação relevante nos termos do artigo 248.º do Código dos Valores Mobiliários. -/
theorem DeadRef_16407 : citesRevoked a256858 "decreto" "7" a1265 { act := "DL 486/1999", art := "248", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings