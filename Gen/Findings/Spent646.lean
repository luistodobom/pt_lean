import PtLaw.Basic
import Gen.Acts.S646
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 18/1999 art. 2 (decreto): É concedida ao Governo autorização para revogar o artigo 5.º do Decreto-Lei n.º 49319, de 25 de Outubro de 1969, sem prejuízo de os benefícios fiscais concedidos no âmbito do contrato de concessão da construção, conserva -/
theorem Spent_21437 : dateBefore 25 10 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 98/1999 art. 3 (decreto): As medidas preventivas cessam a sua vigência com a ocorrência de uma das seguintes circunstâncias: a) Com a entrada em vigor das normas provisórias ou da alteração ou revisão do Plano de Pormenor para a Zona do Recinto d -/
theorem Spent_21438 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 98-A/1999 art. 5 (anexo): 1 - O capital social é de 3 milhões de contos, dividido em 3000000 acções de 1000$00 cada uma, subscrito integralmente pelo Estado e por este imediatamente realizado em dinheiro em 1 milhão de contos. 2 - O remanescente  -/
theorem Spent_21439 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings