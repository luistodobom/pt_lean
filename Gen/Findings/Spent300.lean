import PtLaw.Basic
import Gen.Acts.S300
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 729-I/1975 art. 11 (decreto): 1. O pagamento dos juros de 1975 será feito pelo Banco de Portugal mediante a aposição de carimbo de "pago» nas cautelas representativas das obrigações emitidas, devendo a Junta do Crédito Público pôr à disposição daquel -/
theorem Spent_20241 : dateBefore 15 3 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 729-J/1975 art. 11 (decreto): 1. O pagamento dos juros de 1975 será feito pelo Banco Nacional Ultramarino mediante a aposição de carimbo de "pago» nas cautelas representativas das obrigações emitidas, devendo a Junta do Crédito Público pôr à disposiç -/
theorem Spent_20242 : dateBefore 15 3 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 729-K/1975 art. 11 (decreto): 1. O pagamento dos juros de 1975 será feito pelo Banco de Angola mediante a aposição de carimbo de "pago» nas cautelas representativas das obrigações emitidas, devendo a Junta do Crédito Público pôr à disposição daquele  -/
theorem Spent_20243 : dateBefore 15 3 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 736/1975 art. 4 (decreto): Desde a data da entrada em vigor do Decreto-Lei n.º 463/75, de 27 de Agosto, até à data da entrada em vigor do presente diploma consideram-se suspensos os prazos de prescrição do direito e da caducidade de acção. Visto e -/
theorem Spent_20244 : dateBefore 12 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 737/1975 art. 1 (decreto): 1. A apresentação, para publicação no Diário do Governo, dos documentos referidos no n.º 1 do artigo 36.º do Decreto-Lei n.º 49381, de 15 de Novembro de 1969, respeitantes ao exercício de 1974, deverá ser feita até 31 de -/
theorem Spent_20245 : dateBefore 31 1 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 737/1975 art. 5 (decreto): a) Nos trinta dias seguintes à publicação no Diário do Governo não comunicarem por escrito à Inspecção-Geral de Finanças a respectiva data da publicação; b) Até 31 de Janeiro de 1976 não hajam comunicado à Inspecção-Gera -/
theorem Spent_20246 : dateBefore 31 1 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings