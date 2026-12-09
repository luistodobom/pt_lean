import PtLaw.Basic
import Gen.Acts.S325
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 17/1977 art. 2 (decreto): 22500 contos até 31 de Dezembro de 1976; 45000 contos em 1977, até 31 de Dezembro; 22500 contos em 1978, até 30 de Junho. -/
theorem Spent_20338 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 79/1977 art. 1 (decreto): São julgadas em falha todas as dívidas e juros de mora provenientes da taxa a que se refere o Decreto-Lei n.º 47470, de 31 de Dezembro de 1966, devida pelos vinicultores à Junta Nacional do Vinho, até à data da entrada e -/
theorem Spent_20339 : dateBefore 31 12 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 29/1977 art. 60 (decreto): 1.º Este Convénio fica sujeito à ratificação, aceitação ou aprovação dos governos signatários, de acordo com os seus respectivos processos constitucionais. 2.º Exceptuado o disposto no artigo 61.º, os instrumentos de rat -/
theorem Spent_20340 : dateBefore 30 9 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings