import PtLaw.Basic
import Gen.Acts.S221
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 303/1970 art. 1 (decreto): Os avisos de abertura dos estágios previstos no Decreto-Lei n.º 49119, de 14 de Julho de 1969, e nos Decretos n.os 49204 e 49205, de 25 de Agosto de 1969, serão publicados simultâneamente e até 15 de Maio de cada ano. -/
theorem Spent_19827 : dateBefore 25 8 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 335/1970 art. 3 (decreto): Para compensar as câmaras municipais da perda de rendimentos durante o 2.º semestre do corrente ano, é aberto no Ministério das Finanças um crédito especial da quantia de 13750000$00, destinado a constituir a alínea 2 "S -/
theorem Spent_19828 : dateBefore 6 6 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings