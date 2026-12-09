import PtLaw.Basic
import Gen.Acts.S750
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 172/2007 art. 13 (decreto): Os isqueiros colocados no mercado antes da entrada em vigor do presente decreto-lei e que não cumpram o aqui estabelecido podem ser fornecidos ao utilizador final até 11 de Março de 2008 tendo em vista o esgotamento dos  -/
theorem Spent_21791 : dateBefore 11 3 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 184/2007 art. 13 (decreto): Até 31 de Dezembro de 2010, tendo em vista a possibilidade de adaptação das entidades referidas no n.º 1 do artigo 3.º ao regime de recirculação de moedas de euros previsto no presente decreto-lei, não são instaurados pr -/
theorem Spent_21792 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings