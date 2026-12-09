import PtLaw.Basic
import Gen.Acts.S603
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RCM 96-B/1995 art. 4 (decreto): A venda directa acima referida será efectuada sob a condição resolutiva de, até ao dia 30 de Setembro de 1996, se encontrar concluído o saneamento financeiro da CNP a realizar pelo Estado, de acordo com o previsto no n.º -/
theorem Spent_21285 : dateBefore 30 9 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 41/1995 art. 14 (decreto): 1 - Qualquer Estado cuja administração de telecomunicações seja membro da CEPT pode tornar-se Parte Contratante, mediante: a) Assinatura sem reserva de ratificação, aceitação ou aprovação; ou b) Assinatura sujeita a rati -/
theorem Spent_21286 : dateBefore 23 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 269-A/1995 art. 42 (decreto): Até 31 de Dezembro de 1996 poderão ser atribuídas aos inspectores técnicos de 2.ª classe as funções referidas no n.º 4 do artigo 29.º -/
theorem Spent_21287 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings