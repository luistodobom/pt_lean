import PtLaw.Basic
import Gen.Acts.S665
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 118/2000 art. 1 (decreto): Os contratos de trabalho a termo certo, vigentes em 1 de Março de 2000, celebrados pelo Serviço de Prevenção e Tratamento da Toxicodependência, ao abrigo da autorização concedida pelo despacho conjunto n.º 242/98, de 27  -/
theorem Spent_21489 : dateBefore 28 2 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 131/2000 art. único (decreto): «2.º A presente portaria mantém-se em vigor até 30 de Março de 2002.» Visto e aprovado em Conselho de Ministros de 12 de Maio de 2000. - António Manuel de Oliveira Guterres. - Joaquim Augusto Nunes Pina Moura. - Joaquim  -/
theorem Spent_21490 : dateBefore 30 3 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 143/2000 art. 1 (decreto): O presente diploma estabelece as normas a que devem obedecer os XIV Recenseamento Geral da População e IV Recenseamento Geral da Habitação, adiante designados, abreviadamente, por Censos 2001, a realizar em todo o territ -/
theorem Spent_21491 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 13/2000 art. 1 (decreto): 1 - É suspensa a vigência do Decreto-Lei n.º 555/99, de 16 de Dezembro, até ao dia 31 de Dezembro de 2000, inclusive, sendo repristinada a legislação referida no artigo 129.º do diploma e a respectiva regulamentação, que -/
theorem Spent_21492 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings