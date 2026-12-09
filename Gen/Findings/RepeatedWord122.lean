import PtLaw.Basic
import Gen.Acts.S122
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44794/1962 art. 2 (decreto):  e 250000$00 no corrente ano e 244374$00, ou o que se apurar como saldo, no ano de 1963. Publique-se e e cumpra-se como nele se contém. Paços do Governo da República  -/
theorem RepeatedWord_18890 : repeatedWord " e 250000$00 no corrente ano e 244374$00, ou o que se apurar como saldo, no ano de 1963. Publique-se e e cumpra-se como nele se contém. Paços do Governo da República " "e" := by decide +kernel

/-- DL 44809/1962 art. 2 (decreto):  igna a Comissão constituída em virtude do artigo 31; b) "Saldo das obrigações» designa a quantidade de de trigo que um país exportador é obrigado a pôr à disposição d  -/
theorem RepeatedWord_18909 : repeatedWord " igna a Comissão constituída em virtude do artigo 31; b) \"Saldo das obrigações» designa a quantidade de de trigo que um país exportador é obrigado a pôr à disposição d " "de" := by decide +kernel

end PtLaw.Findings