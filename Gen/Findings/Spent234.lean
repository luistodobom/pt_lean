import PtLaw.Basic
import Gen.Acts.S234
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 264/1971 art. 4 (decreto): 1. A eleição da Junta de Freguesia de Santa Bárbara realizar-se-á no dia que for designado pelo presidente da Câmara Municipal da Ribeira Grande e serão eleitores os chefes de família da respectiva área inscritos no rece -/
theorem Spent_19889 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 278/1971 art. 7 (decreto): O presente diploma entra imediatamente em vigor e é desde já aplicável aos prédios que à data da sua publicação estejam construídos ou em construção sem prévia licença municipal e cuja situação não haja sido regularizada -/
theorem Spent_19890 : dateBefore 16 6 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 282/1971 art. 2 (decreto): 1. Os encargos resultantes da execução deste diploma serão satisfeitos no ano de 1972 pela verba do Orçamento Geral do Estado "Encargos Gerais da Nação - Forças militares extraordinárias no ultramar», não podendo exceder -/
theorem Spent_19891 : dateBefore 31 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 285/1971 art. 14 (decreto): Os contentores poderão ser utilizados no tráfego interno desde que sigam por um caminho tanto quanto possível directo até ao local ou até um ponto próximo do local onde devam ser carregadas as mercadorias a exportar ou a -/
theorem Spent_19892 : dateBefore 18 6 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 293/1971 art. único (decreto): Nos termos do n.º 2 do artigo 1.º do Decreto-Lei n.º 49414, de 24 de Novembro de 1969, é fixada em 300000 contos a importância das obrigações a emitir no ano de 1971 pelo governador-geral de Moçambique ao abrigo do n.º 1 -/
theorem Spent_19893 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings