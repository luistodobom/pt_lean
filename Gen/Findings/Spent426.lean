import PtLaw.Basic
import Gen.Acts.S426
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 22/1983 art. 4 (decreto): Só serão abrangidas pelo regime de segurança social do pessoal do serviço doméstico as situações a que se refere o artigo 19.º do Decreto Regulamentar n.º 43/82, de 22 de Julho, cuja inscrição tenha sido efectuada até à  -/
theorem Spent_20680 : dateBefore 1 3 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 134/1983 art. 4 (decreto): Por infracções ao disposto no Regulamento anexo ao presente decreto-lei cometidas até 30 de Junho de 1983 só poderão ser levantados autos de notícia com prévia autorização do director-geral das Contribuições e Impostos,  -/
theorem Spent_20681 : dateBefore 30 6 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 139/1983 art. 4 (decreto): 1 - Os médicos licenciados em 1976, 1977, 1978 e 1979 que ocupem lugares da carreira de clínica geral à data da abertura dos concursos de clínica geral, a realizar durante o ano de 1983, podem candidatar-se aos referidos -/
theorem Spent_20682 : dateBefore 31 12 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings