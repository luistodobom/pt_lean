import PtLaw.Basic
import Gen.Acts.S237
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 419/1971 art. 2 (decreto): Emissora Nacional de Radiodifusão Encargos diversos referentes aos anos de 1970 e anteriores, resultantes do normal funcionamento dos seus serviços ... 2193993$10 Instituto de Assistência Nacional aos Tuberculosos Encarg -/
theorem Spent_19897 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 427/1971 art. 24 (decreto): A presente Convenção permanecerá, até ao dia 1 de Julho de 1966, à disposição, para a sua assinatura, dos Estados que foram convidados a fazer-se representar na Conferência realizada em Berna, de 21 a 26 de Fevereiro de  -/
theorem Spent_19898 : dateBefore 1 7 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings