import PtLaw.Basic
import Gen.Acts.S231
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 85/1971 art. 1 (decreto): Para os fins previstos na Lei n.º 2133, de 20 de Dezembro de 1967, é autorizada a emissão de um empréstimo interno, amortizável, denominado "Obrigações do Tesouro, 5 por cento, 1971 - III Plano de Fomento», até à importâ -/
theorem Spent_19880 : dateBefore 20 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 93/1971 art. 4 (decreto): 1. O Centro Hospitalar de Coimbra reger-se-á, em tudo quanto não estiver previsto neste diploma, pelo disposto no Decreto-Lei n.º 48357 e no Decreto n.º 48358, de 27 de Abril de 1968, com as alterações introduzidas pelo  -/
theorem Spent_19881 : dateBefore 27 4 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 98/1971 art. 1 (decreto): Nos regulamentos do Decreto-Lei n.º 49369, de 11 de Novembro de 1969, poderão ser estabelecidas multas até 300000$00, aplicáveis administrativamente, para a punição das infracções aos respectivos regimes. -/
theorem Spent_19882 : dateBefore 11 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 108/1971 art. 3 (decreto): 1. Para o património do novo concelho transitarão todos os bens imóveis do concelho da Praia que se localizem na sua área, os rendimentos municipais nela já cobrados durante o ano de 1971 e, bem assim, os móveis que equi -/
theorem Spent_19883 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 116/1971 art. 13 (decreto): Até à realização das necessárias alterações orçamentais, os encargos com a execução do disposto neste decreto-lei serão satisfeitos de conta das disponibilidades das dotações inscritas para pessoal nos orçamentos dos ser -/
theorem Spent_19884 : dateBefore 24 3 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings