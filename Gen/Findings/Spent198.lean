import PtLaw.Basic
import Gen.Acts.S198
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48609/1968 art. 2 (decreto): Em 1968 ... 7000000$00 Em 1969 ... 12500000$00 § único. A importância fixada para o ano de 1969 será acrescida do saldo apurado no ano de 1968. Publique-se e cumpra-se como nele se contém. Paços do Governo da República,  -/
theorem Spent_19708 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48614/1968 art. 2 (decreto): Em 1968 ... 1500000$00 Em 1969 ... 1000000$00 § único. A importância fixada para o ano de 1969 será acrescida do saldo apurado no ano de 1968. Publique-se e cumpra-se como nele se contém. Paços do Governo da República, 8 -/
theorem Spent_19709 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48631/1968 art. 1 (decreto): As primeiras eleições de vereadores das Câmaras Municipais de Luanda e de Lourenço Marques a efectuar sob o regime instituído pelo Decreto n.º 48575, de 12 de Setembro do ano corrente, realizar-se-ão no ano de 1969, em d -/
theorem Spent_19710 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48658/1968 art. 2 (decreto): Em face do disposto no artigo anterior e por terem sido já liquidados ao adjudicatário da obra em 1967623000$00, fica a Direcção-Geral dos Edifícios e Monumentos Nacionais autorizada a despender no corrente ano de 1968,  -/
theorem Spent_19711 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings