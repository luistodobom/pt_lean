import PtLaw.Basic
import Gen.Acts.S616
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 1/1997 art. 3 (decreto): A presente Convenção estará aberta à assinatura de todos os Estados, na sede da Organização das Nações Unidas, em Nova Iorque, durante um período de 12 meses contados a partir de 10 de Abril de 1981. -/
theorem Spent_21339 : dateBefore 10 4 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 15/1997 art. 3 (decreto): Até 31 de Dezembro de 1996, por portaria conjunta dos Ministros das Finanças, da Economia e da Agricultura, do Desenvolvimento Rural e das Pescas, será fixado o valor do factor de correcção para o mercado português (FC)  -/
theorem Spent_21340 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 3/1997 art. 3 (decreto): 1 - Nos processos respeitantes a pretensões dos particulares, a contratos ou a pagamentos cujos documentos tenham sido destruídos ou gravemente danificados pelo incêndio, consideram-se suspensos todos os prazos legais, r -/
theorem Spent_21341 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings