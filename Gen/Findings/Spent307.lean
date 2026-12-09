import PtLaw.Basic
import Gen.Acts.S307
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 229-B/1976 art. 2 (decreto): São prorrogados até ao dia 31 de Maio de 1976 os prazos referidos no artigo 2.º do referido decreto-lei no que respeita às empresas nacionalizadas dependentes do Ministério dos Transportes e Comunicações. -/
theorem Spent_20273 : dateBefore 31 5 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 239/1976 art. 37 (decreto): No prazo de três meses, a contar da data da entrada em vigor deste decreto-lei, será regulamentada a criação dos órgãos responsáveis pela sua aplicação. Até essa data, a responsabilidade pela aplicação deste diploma cabe -/
theorem Spent_20274 : dateBefore 26 3 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings