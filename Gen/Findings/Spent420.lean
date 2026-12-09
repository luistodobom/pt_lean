import PtLaw.Basic
import Gen.Acts.S420
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 434-S/1982 art. 1 (decreto): Poderão requerer a reintegração nos quadros permanentes das Forças Armadas os oficiais e sargentos que, tendo pertencido a estes quadros e que a partir de 1 de Janeiro de 1961 até 1 de Maio de 1974 transitaram para a sit -/
theorem Spent_20662 : dateBefore 1 5 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 435/1982 art. 12 (decreto): 1 - O regulamento dos aldeamentos turísticos será aprovado, até 31 de Dezembro de 1982, por portaria dos membros do Governo que superintendam nos sectores do turismo, ordenamento territorial e habitação e obras públicas. -/
theorem Spent_20663 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 82/1982 art. 48 (decreto): O regime de autonomia administrativa vigorará a partir de 1 de Janeiro de 1983, funcionando a DGEFAP até final do corrente ano como serviço simples. -/
theorem Spent_20664 : dateBefore 1 1 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 82/1982 art. 49 (decreto): 1 - Os encargos resultantes da aprovação do presente diploma serão satisfeitos, no ano de 1982, por conta do orçamento do Ministério da Reforma Administrativa. 2 - Os encargos decorrentes da integração do pessoal a que a -/
theorem Spent_20665 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 84/1982 art. 60 (decreto): Até à implantação das estruturas criadas por este Regulamento, as obras continuarão a ser geridas pelas associações de regantes e beneficiários existentes, que se regerão pelas normas actualmente em vigor, na parte não e -/
theorem Spent_20666 : dateBefore 18 10 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 86/1982 art. 18 (decreto): Até ao início da execução das estruturas criadas por este Regulamento, as obras continuarão a ser geridas pelas associações de regantes e beneficiários ou pelas associações de proprietários, que se regerão pelas normas a -/
theorem Spent_20667 : dateBefore 2 11 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings