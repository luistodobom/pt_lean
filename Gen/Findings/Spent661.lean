import PtLaw.Basic
import Gen.Acts.S661
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 7/2000/M art. 48 (decreto): Os quantitativos das taxas actualmente praticadas mantêm-se em vigor até à sua substituição, nos termos previstos nas disposições aplicáveis. Aprovado em sessão plenária da Assembleia Legislativa Regional em 20 de Janeir -/
theorem Spent_21479 : dateBefore 14 2 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 24/2000 art. 1 (decreto): «b) No dia 30 de Abril de 2000, no caso de até esta data não terem entrado em vigor os instrumentos referidos na alínea anterior.» -/
theorem Spent_21480 : dateBefore 30 4 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 33/2000 art. 23 (decreto): 1 - Sem prejuízo do disposto na lei, a EURO 2004, S. A., dissolve-se pelo decurso do prazo pelo qual é constituída, entrando em liquidação no dia 1 de Janeiro de 2005. 2 - A liquidação deve estar encerrada e a partilha a -/
theorem Spent_21481 : dateBefore 30 6 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2000/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio,  -/
theorem Spent_21482 : dateBefore 31 1 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings