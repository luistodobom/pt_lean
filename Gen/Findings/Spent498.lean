import PtLaw.Basic
import Gen.Acts.S498
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 383-A/1987 art. 3 (decreto): As remunerações acessórias ou prémios de produtividade que, por força de disposições legais específicas, acresçam aos vencimentos dos cargos dirigentes pelo exercício da respectiva função são congeladas nos quantitativos -/
theorem Spent_20887 : dateBefore 31 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 386/1987 art. 2 (decreto): Os encargos resultantes do presente diploma serão suportados, durante o corrente ano, pelo orçamento da Secretaria-Geral do Ministério do Planeamento e da Administração do Território. Visto e aprovado em Conselho de Mini -/
theorem Spent_20888 : dateBefore 10 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto lei 387/1987 art. 53 (decreto): Todos os medicamentos de uso veterinário, autorizados até à data de entrada em vigor deste diploma, terão de ser revistos até 6 de Novembro de 1991. CAPÍTULO IX Disposições transitórias -/
theorem Spent_20889 : dateBefore 6 11 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 394/1987 art. 2 (decreto): 1 - Os contratos vigentes à data da entrada em vigor do presente decreto-lei ficam automaticamente adaptados ao presente normativo, sem prejuízo do direito das seguradoras ao prémio suplementar que for devido, cuja cobra -/
theorem Spent_20890 : dateBefore 1 1 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings