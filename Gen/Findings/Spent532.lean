import PtLaw.Basic
import Gen.Acts.S532
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 13/1990/M art. 1 (decreto): Os prazos de remição conferidos ao senhorio pela segunda parte da alínea a) do artigo 1.º do Decreto Legislativo Regional n.º 1/87/M, de 10 de Janeiro, e ao proprietário do prédio confinante pela alínea b) do mesmo prece -/
theorem Spent_20973 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 169/1990 art. 1 (decreto): 1 - É suspensa a cobrança da totalidade dos direitos de importação aplicáveis às mercadorias constantes do anexo ao presente diploma, que dele faz parte integrante, quando estejam nas condições previstas nos artigos 9.º  -/
theorem Spent_20974 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings