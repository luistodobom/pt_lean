import PtLaw.Basic
import Gen.Acts.S530
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 69/1990 art. 32 (decreto): 1 - As câmaras municipais devem promover a elaboração e aprovação dos planos directores municipais dos respectivos municípios até 31 de Dezembro de 1991. 2 - A partir de 1 de Janeiro de 1992 a declaração de utilidade púb -/
theorem Spent_20968 : dateBefore 1 1 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 6/1990 art. 48 (decreto): 1 - A presente Convenção ficará aberta para assinatura de 1 de Julho de 1974 até, inclusive, 30 de Junho de 1975, na sede da Organização das Nações Unidas, e em seguida ficará aberta para adesão. 2 - Todos os Estados têm -/
theorem Spent_20969 : dateBefore 30 6 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 105-A/1990 art. 21 (decreto): No ano de 1990 mantém-se suspensa a aplicação da alínea b) do artigo 97.º do Decreto-Lei n.º 519-D1/79, de 29 de Dezembro, pelo que o subsídio poderá ir até 60% dos encargos com o pessoal do Laboratório Nacional de Engen -/
theorem Spent_20970 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 105-A/1990 art. 23 (decreto): É prorrogado até 31 de Dezembro de 1990 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decreto-Lei n.º 427/89, de  -/
theorem Spent_20971 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings