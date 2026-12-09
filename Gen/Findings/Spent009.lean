import PtLaw.Basic
import Gen.Acts.S009
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 262/1986 art. 536 (anexo): As sociedades de revisores oficiais de contas que, ao abrigo do artigo 4.º do Decreto-Lei n.º 49381, de 15 de Novembro de 1969, estiverem, à data da entrada em vigor desta lei, a exercer funções de conselho fiscal manter -/
theorem Spent_17567 : dateBefore 15 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 403/1986 art. 5 (decreto): 1 - Sem prejuízo do disposto no n.º 2, é revogada toda a legislação anterior referente às matérias abrangidas pelo Código do Registo Comercial, designadamente o Decreto-Lei n.º 42644, de 14 de Novembro de 1959, o regulam -/
theorem Spent_17568 : dateBefore 14 11 1959 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 384/1987 art. 20 (corpo): 1 - Até 1 de Janeiro de 1992 poderão ser celebrados contratos-programa, plurissectoriais ou sectoriais, e acordos de colaboração ainda que os respectivos projectos se localizem em áreas não abrangidas por planos director -/
theorem Spent_17569 : dateBefore 1 1 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings