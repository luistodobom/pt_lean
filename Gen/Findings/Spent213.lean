import PtLaw.Basic
import Gen.Acts.S213
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 49410/1969 art. 45 (decreto): 2. Para os servidores mandados aposentar ou reformar obrigatòriamente até 31 de Dezembro de 1969 e para os que tenham requerido a sua aposentação ou reforma até à mesma data, continuará a atender-se, para o cômputo da pe -/
theorem Spent_19789 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49424/1969 art. único (decreto): Fica autorizada a Comissão Administrativa de Obras da Santa Casa da Misericórdia de Lisboa a despender, durante o ano de 1970, em pagamentos relativos às obras de construção do prédio da Rua do Tenente Espanca, 27, nos t -/
theorem Spent_19790 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49431/1969 art. 21 (decreto): A comparticipação emolumentar que vem sendo paga aos escrivães, aspirantes e cabos-de-mar do quadro de pessoal civil dos Serviços de Marinha da província, nos termos do artigo 3.º da Portaria Provincial n.º 6400, de 28 d -/
theorem Spent_19792 : dateBefore 28 3 1946 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings