import PtLaw.Basic
import Gen.Acts.S638
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 247/1998 art. 18 (decreto): No ano de 1998, o prazo de candidatura inicia-se 10 dias após a publicação do presente diploma e termina nos 45 dias subsequentes. Visto e aprovado em Conselho de Ministros de 2 de Julho de 1998. - António Manuel de Oliv -/
theorem Spent_21415 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 39/1998 art. 24 (anexo): A presente Convenção ficará aberta para assinatura por todos os Estados até 31 de Dezembro de 1995 na sede das Nações Unidas, em Nova Iorque. -/
theorem Spent_21416 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 61/1998 art. 115 (decreto): O disposto no n.º 1 do artigo 109.º vigorará até ao dia 31 de Dezembro do ano de 2000. -/
theorem Spent_21417 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings