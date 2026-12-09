import PtLaw.Basic
import Gen.Acts.S535
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 246/1990 art. 8 (decreto): 1 - Transitoriamente e até 31 de Dezembro de 1991, os centros regionais de segurança social asseguram o pagamento ao pessoal das Casas do Povo que não reúna as condições de integração nos quadros dos referidos centros po -/
theorem Spent_20979 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 244/1990 art. 4 (decreto): Até à entrada em vigor do decreto regulamentar relativo à Direcção-Geral dos Mercados Agrícolas e da Indústria Agro-Alimentar, previsto no n.º 1 do artigo 3.º do Decreto-Lei n.º 56/90, de 13 de Fevereiro, as competências -/
theorem Spent_20980 : dateBefore 14 7 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 21/1990 art. 8 (decreto): Até à efectivação das necessárias adaptações, o GAC mantém a actual expressão orçamental. Presidência do Conselho de Ministros, 18 de Junho de 1990. - Aníbal António Cavaco Silva - Luís Miguel Couceiro Pizarro Beleza - J -/
theorem Spent_20981 : dateBefore 14 7 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 23/1990 art. 19 (decreto): Até à efectivação das necessárias adaptações, mantém-se a actual expressão orçamental do GPEP, continuando os encargos com o pessoal do quadro único do Ministério a ser suportados pelas verbas inscritas no capítulo 01, d -/
theorem Spent_20982 : dateBefore 17 7 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings