import PtLaw.Basic
import Gen.Acts.S348
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 404/1978 art. 10 (decreto): As contas devedoras mencionadas no n.º 1 do artigo 8.º e no n.º 1 do artigo 9.º serão regularizadas até 31 de Dezembro de 1978, mediante a entrega pelo IPE do número correspondente de obrigações previstas nesta portaria  -/
theorem Spent_20413 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 404/1978 art. 12 (decreto): 1 - Se as participações transferidas para o IPE, por força do artigo 2.º do Decreto-Lei n.º 285/77, de 13 de Julho, forem por este alienadas a terceiros, o produto da respectiva alienação, nas condições em que a mesma se -/
theorem Spent_20414 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 208/1978 art. 10 (decreto): As despesas com os abonos ao pessoal ora integrado na Direcção-Geral de Fazenda e no Centro de Informação e Documentação Administrativa e outras despesas correntes continuarão até final do ano em curso a ser satisfeitas  -/
theorem Spent_20415 : dateBefore 11 7 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 26/1978 art. 59 (decreto): 1 - O pessoal das carreiras de oficial administrativo, de escriturário-dactilógrafo, de desenhador, de motorista e de telefonista, indicados no mapa anexo ao presente diploma, manterão até 31 de Dezembro de 1978 as letra -/
theorem Spent_20416 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 26/1978 art. 68 (decreto): Até final do corrente ano económico os encargos com os abonos ao pessoal e outras despesas correntes continuarão a ser satisfeitos por conta das mesmas dotações orçamentais que vinham suportando esses encargos, mediante  -/
theorem Spent_20417 : dateBefore 11 7 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings