import PtLaw.Basic
import Gen.Acts.S137
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 45519/1963 art. 2 (decreto): 20000000$00 no ano de 1964; 20000000$00 no ano de 1965; 10393907$90 no ano de 1966. § único. Às importâncias fixadas para cada ano acrescem os saldos dos anos anteriores. Publique-se e cumpra-se como nele se contém. Paço -/
theorem Spent_19075 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45521/1963 art. 20 (decreto): As primeiras eleições para as juntas distritais e de freguesia terão lugar, em cada província, durante o ano de 1964, nos períodos fixados por portaria do Ministro do Ultramar, ouvidos os governadores das respectivas pro -/
theorem Spent_19076 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 45527/1964 art. 13 (decreto): Todas as receitas serão depositadas na Caixa Geral de Depósitos, Crédito e Previdência, na conta especial denominada "Fundo de Socorro Social», à ordem da Direcção-Geral da Assistência, que as contabilizará, bem como as  -/
theorem Spent_19078 : dateBefore 31 5 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45530/1964 art. único (decreto): O saldo de 110000$00 apurado em 1963 e correspondente aos trabalhos ainda não realizados pelo Gabinete de Estudos Técnicos de Organização - Orgatec e incluídos na execução do estudo cujo contrato foi autorizado pelo Decr -/
theorem Spent_19079 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45536/1964 art. único (decreto): É a Direcção-Geral dos Serviços Hidráulicos autorizada a despender no ano de 1964 a importância apurada como saldo no fim do ano de 1963 do contrato da empreitada de construção do molhe da Senhora da Guia, no porto de Vi -/
theorem Spent_19080 : dateBefore 31 12 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45542/1964 art. 2 (decreto): 936000$00 no ano de 1964; 2184000$00 no ano de 1965. § único. À importância fixada para o ano de 1965 acresce o saldo do ano anterior. Publique-se e cumpra-se como nele se contém. Paços do Governo da República, 24 Janeir -/
theorem Spent_19081 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 45543/1964 art. 1 (decreto): Aos componentes das organizações provinciais de voluntários que venham a falecer ou a incapacitar-se por causa directamente ligada ao cumprimento dos seus deveres é aplicável o disposto nos artigos 314.º a 328.º do Estat -/
theorem Spent_19082 : dateBefore 26 1 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings