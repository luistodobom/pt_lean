import PtLaw.Basic
import Gen.Acts.S259
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 247/1973 art. 3 (decreto): O presente decreto, no que respeita à criação dos novos distritos de Nampula e da Ilha, entrará em vigor em 1 de Janeiro de 1974, mantendo-se até esta data o distrito de Moçambique com os actuais limites. Marcello Caetan -/
theorem Spent_20017 : dateBefore 1 1 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 251/1973 art. 2 (decreto): Às embarcações que têm vindo a exercer a pesca de arrasto e àquelas cuja autorização de construção não caducou até 1 de Julho de 1972 - embarcações cuja relação será publicada em edital da Direcção Provincial dos Serviço -/
theorem Spent_20018 : dateBefore 1 7 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 261/1973 art. 2 (decreto): 1. Os encargos resultantes da execução deste diploma serão satisfeitos no ano de 1974 pela verba do Orçamento Geral do Estado "Encargos Gerais da Nação - Forças Militares Extraordinárias no Ultramar», não podendo exceder -/
theorem Spent_20020 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 265/1973 art. 24 (decreto): Os encargos resultantes da execução do presente diploma serão suportados, no ano de 1973, por força de dotação global a inscrever em capítulo próprio do Orçamento Geral do Estado, com a contrapartida possível nas disponi -/
theorem Spent_20021 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 385/1973 art. 98 (decreto): § único. As taxas acima referidas dizem respeito ao transporte de bagagens desde a embarcação até ao local onde está instalado o posto alfandegário e vice-versa. Mantêm-se as disposições dos §§ 2.º e 3.º do artigo 97.º M -/
theorem Spent_20022 : dateBefore 17 5 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 296/1973 art. único (decreto): Continua suspenso, até 31 de Dezembro de 1973, o pagamento do imposto de minas liquidado à Empresa Carbonífera do Douro, S. A. R. L., pela sua mina de carvão do couto mineiro do Pejão, concelho de Castelo de Paiva, e que -/
theorem Spent_20024 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings