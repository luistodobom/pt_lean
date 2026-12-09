import PtLaw.Basic
import Gen.Acts.S356
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 178/1978 art. 2 (decreto): Em 1978 ... 100000$00 Em 1979 ... 459527$90 2 - A importância fixada para o ano de 1979 será acrescida do saldo apurado no ano de 1978. -/
theorem Spent_20442 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 452/1978 art. 1 (decreto): As condições de primeiro provimento ao abrigo do artigo 55.º do Decreto-Lei n.º 548/77, de 31 de Dezembro, a que alude o artigo 2.º do Decreto-Lei n.º 105/78, de 23 de Maio, serão aplicáveis até 30 de Junho de 1979, cons -/
theorem Spent_20443 : dateBefore 30 6 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução 9/1979 art. 4 (decreto): Para dar direito aos créditos definidos no artigo 1, os contratos privados com os fornecedores franceses deverão ser celebrados no máximo até 31 de Dezembro de 1979. Deverão atingir um montante mínimo de 3 milhões de fra -/
theorem Spent_20444 : dateBefore 31 12 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 61/1979 art. 1 (decreto): 1 - Os credores dos ex-titulares de direitos sobre prédios nacionalizados ou expropriados, seus equipamentos, benfeitorias, efectivos pecuários afectos à exploração de tais prédios e frutos pendentes à data da nacionaliz -/
theorem Spent_20445 : dateBefore 15 3 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings