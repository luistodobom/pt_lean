import PtLaw.Basic
import Gen.Acts.S333
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 322/1977 art. 10 (decreto): Os encargos resultantes da execução do presente diploma serão satisfeitos, durante o ano de 1977, por conta das verbas inscritas no cap. 08 "Diversos», cód. 41.00 "Transferências - Instituições particulares», do orçament -/
theorem Spent_20364 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 324/1977 art. 2 (decreto): A autorização concedida ao Governo pelo n.º 2 do artigo 11.º do Decreto-Lei n.º 43341, de 22 de Novembro de 1960, abrangerá todos os encargos inerentes à realização da participação de Portugal no capital social do Banco  -/
theorem Spent_20365 : dateBefore 22 11 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 64/1977 art. 26 (decreto): 1. O Governo promoverá a reforma dos fundos financeiros, integrando-os tanto quanto possível no sistema financeiro estadual ou nacionalizado e suprimindo os fundos financeiros e os fundos de facto cuja existência careça  -/
theorem Spent_20366 : dateBefore 1 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 64/1977 art. 30 (decreto): 1. Até à publicação de lei especial definidora da estrutura e regime das contas públicas estaduais, elas reger-se-ão pela lei em vigor, com as alterações que o Governo introduzir para o ano em curso. 2. A Conta Geral do  -/
theorem Spent_20367 : dateBefore 31 10 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings