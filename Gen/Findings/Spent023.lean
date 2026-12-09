import PtLaw.Basic
import Gen.Acts.S023
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 75/2006 art. 15 (decreto): 1 - Qualquer túnel cujo projecto não tenha sido aprovado pela autoridade competente até 20 de Abril de 2006 fica sujeito ao regime previsto no presente decreto-lei. 2 - Os túneis a que se refere o número anterior devem s -/
theorem Spent_3072 : dateBefore 20 4 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 75/2006 art. 18 (decreto): 1 - A renovação dos túneis já em serviço deve ser planeada de forma a estar concluída até 20 de Abril de 2014. 2 - À renovação dos túneis integrados na rede rodoviária nacional, não incluída na rede rodoviária transeurop -/
theorem Spent_3073 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 76-A/2006 art. 43 (decreto): O disposto na presente subsecção apenas vigora até 31 de Dezembro de 2006, enquanto não entrar em vigor o n.º 2 do artigo 28.º do Decreto-Lei n.º 87/2001, de 17 de Março, modificado pelo artigo 33.º deste diploma, que el -/
theorem Spent_3074 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 76-A/2006 art. 536 (anexo): As sociedades de revisores oficiais de contas que, ao abrigo do artigo 4.º do Decreto-Lei n.º 49381, de 15 de Novembro de 1969, estiverem, à data da entrada em vigor desta lei, a exercer funções de conselho fiscal manter -/
theorem Spent_3075 : dateBefore 15 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 70/2006 art. 9 (decreto): No ano de 2006, a contribuição financeira prevista no artigo 5.º do presente decreto-lei referenciada a (euro) 100000 é proporcional ao tempo decorrido entre a instituição da Fundação e o fim do ano. -/
theorem Spent_3076 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings