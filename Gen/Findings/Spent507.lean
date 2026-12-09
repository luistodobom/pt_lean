import PtLaw.Basic
import Gen.Acts.S507
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 250/1988 art. 7 (decreto): a) Efectuar a cobrança da taxa criada pelo Decreto-Lei n.º 44158, de 17 de Janeiro de 1962; b) Fornecer à DGP, através dos seus órgãos competentes, até ao dia 10 de cada mês, uma relação dos abates realizados no mês ante -/
theorem Spent_20904 : dateBefore 17 1 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings