import PtLaw.Basic
import Gen.Acts.S861
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 167/2014 art. 24 (decreto): Até à aprovação do Manual de Boas Práticas Laboratoriais de Genética Médica, aplica-se o Manual de Boas Práticas Laboratoriais aprovado pelo Despacho n.º 8835/2001 (2.ª Série), de 27 de abril de 2001, com exceção do desc -/
theorem Spent_22179 : dateBefore 27 4 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 55/2014 art. 4 (decreto): O artigo 501.º do Código do Trabalho, com a redação da presente lei, não se aplica às convenções coletivas denunciadas até 31 de maio de 2014. -/
theorem Spent_22180 : dateBefore 31 5 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 75/2014 art. 6 (decreto): 1 - Até ao final do ano de 2014, o Governo procede à revisão da amplitude dos posicionamentos remuneratórios previstos na TRU para as carreiras para as quais se justifique criar condições de valorização remuneratória fac -/
theorem Spent_22181 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings