import PtLaw.Basic
import Gen.Acts.S373
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 500/1979 art. 4 (decreto): 1 - As dívidas constantes de processos de execuções fiscais instaurados até 31 de Dezembro de 1975, de valor não superior a 500$00 e que não gozem de qualquer privilégio ou garantia real, podem ser julgados em falhas des -/
theorem Spent_20508 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 507/1979 art. 12 (decreto): 1 - É extinto o Serviço de Informação para o Abastecimento Estatal, criado por despacho conjunto de 30 de Janeiro de 1976, publicado no Diário da República, 1.ª série, de 11 de Fevereiro de 1976, e posteriormente integra -/
theorem Spent_20509 : dateBefore 29 11 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 507/1979 art. 13 (decreto): 1 - No ano de 1980, que constituirá um período experimental, a negociação de condições de aquisição incidirá sobre consumos correntes de secretaria e mobiliário de escritório, abrangendo apenas os artigos definidos pela  -/
theorem Spent_20510 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 513-D/1979 art. 17 (decreto): 1 - As licenças de plantação de vinhas concedidas até 31 de Dezembro de 1976, bem como os registos de que haja sido feita comunicação aos interessados até à mesma data e que não tiveram ainda utilização, só poderão tê-la -/
theorem Spent_20511 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings