import PtLaw.Basic
import Gen.Acts.S667
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 183/2000 art. 6 (decreto): Até ao dia 30 de Novembro de 2000, as entidades prestadoras de serviços vinculadas a contratos de execução continuada, designadamente instituições bancárias e financeiras, seguradoras, empresas de telecomunicações, de fo -/
theorem Spent_21497 : dateBefore 30 11 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 186/2000 art. 8 (decreto): A assembleia geral da VianaPolis deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros d -/
theorem Spent_21498 : dateBefore 29 7 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 190/2000 art. 5 (decreto): O disposto no presente diploma vigora até 31 de Dezembro de 2002. Visto e aprovado em Conselho de Ministros de 29 de Junho de 2000. - António Manuel de Oliveira Guterres - Jorge Paulo Sacadura Almeida Coelho - Fernando M -/
theorem Spent_21499 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 25/2000 art. 5 (decreto): É repristinado o regime previsto nos artigos 12.º a 15.º do Decreto-Lei n.º 34-A/90, de 24 de Janeiro, e nos n.os 2, 3 e 4 do artigo 1.º e 6 e 7 do artigo 7.º da Lei n.º 15/92, de 5 de Agosto, até que se esgotem os respe -/
theorem Spent_21500 : dateBefore 9 8 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 680-A/2000 art. 23 (anexo): Os projectos recepcionados até 31 de Dezembro de 2000 poderão ser comparticipados nas despesas efectuadas após 1 de Janeiro de 2000. -/
theorem Spent_21501 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 681/2000 art. 21 (anexo): Os projectos cujas candidaturas no âmbito da presente medida de apoio sejam recepcionadas até 31 de Dezembro de 2000 poderão ser comparticipados nas despesas efectuadas após 19 de Novembro de 1999. -/
theorem Spent_21502 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings