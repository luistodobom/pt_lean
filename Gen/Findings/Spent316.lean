import PtLaw.Basic
import Gen.Acts.S316
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 654-A/1976 art. 17 (decreto): 2. Os encargos resultantes da constituição e funcionamento da Comissão, incluindo a secretaria e o serviço de apoio, são suportados, inteiramente, pelos Serviços de Apoio do Conselho da Revolução. 3. Para satisfação de t -/
theorem Spent_20306 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 671/1976 art. 1 (decreto): 1. Os títulos de acções emitidos por sociedades com sede em Angola depositados em instituições de crédito em território nacional deverão ser depositados na delegação do Banco Comercial de Angola em Lisboa. 2. Mediante de -/
theorem Spent_20307 : dateBefore 18 8 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings