import PtLaw.Basic
import Gen.Acts.S247
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 259/1972 art. 13 (decreto): Os encargos resultantes da publicação do presente diploma serão satisfeitos no ano de 1972 pelas disponibilidades das verbas especialmente inscritas nos orçamentos da reitoria e da Faculdade de Ciências da Universidade d -/
theorem Spent_19946 : dateBefore 31 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 281/1972 art. 2 (decreto): 1. Os encargos resultantes da execução deste diploma serão satisfeitos no ano de 1973 pela verba do Orçamento Geral do Estado "Encargos Gerais da Nação - Forças militares extraordinárias no ultramar», não podendo exceder -/
theorem Spent_19947 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings