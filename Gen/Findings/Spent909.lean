import PtLaw.Basic
import Gen.Acts.S909
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 283/2018 art. 24 (decreto): 1 - O presente Acordo está aberto à assinatura de todos os Estados da América Latina e Caraíbas, dos Estados-Membros da UE e da UE, de 25 de outubro de 2016... até à data da sua entrada em vigor e está sujeito a ratifica -/
theorem Spent_22420 : dateBefore 25 10 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 269/2018 art. 3 (decreto): É prorrogado até 31 de dezembro de 2019 o regime transitório aplicável aos abastecimentos realizados em ou para instalações de consumo próprio, previsto no n.º 2 do artigo 14.º-B da Portaria n.º 246-A/2016, de 8 de setem -/
theorem Spent_22421 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 270/2018 art. 2 (decreto): O termo do prazo para submissão de candidaturas previsto no n.º 1 do artigo 7.º da Portaria n.º 232-B/2018, de 20 de agosto, é prorrogado até 31 de outubro de 2018. -/
theorem Spent_22422 : dateBefore 31 10 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 270/2018 art. 3 (decreto): O termo do prazo para verificação dos prejuízos referido no n.º 2 do artigo 8.º da Portaria n.º 232-B/2018, de 20 de agosto, é prorrogado até 30 de novembro de 2018. -/
theorem Spent_22423 : dateBefore 30 11 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 81/2018 art. 9 (decreto): Em caso de desistência do pedido, até 31 de dezembro de 2019, nos processos administrativos e tributários pendentes de decisão final nos tribunais administrativos e fiscais, incluindo nos tribunais superiores, há dispens -/
theorem Spent_22424 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings