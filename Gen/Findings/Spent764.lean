import PtLaw.Basic
import Gen.Acts.S764
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 69/2008 art. 4 (decreto): 1 -... 2 - Até 1 de Janeiro de 2010 em derrogação do disposto no número anterior, por decisão conjunta dos Ministros da Economia e da Inovação e do Ambiente, do Ordenamento do Território e do Desenvolvimento Regional pod -/
theorem Spent_21827 : dateBefore 1 1 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 78/2008 art. 2 (decreto): O cancelamento de matrículas previsto no presente decreto-lei pode ocorrer até ao dia 31 de Dezembro de 2008, sem prejuízo do disposto no n.º 1 do artigo 5.º -/
theorem Spent_21828 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 7/2008/A art. único (decreto): O relatório final da Comissão Eventual para Avaliação do Real Impacto na Região Autónoma dos Açores do Acordo de Cooperação e Defesa entre a República Portuguesa e os Estados Unidos da América, do Acordo Técnico e do Aco -/
theorem Spent_21829 : dateBefore 30 6 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 10/2008/A art. 6 (decreto): Sem prejuízo das alterações ou das medidas de correcção que venham a ser consideradas necessárias introduzir no PEGRA durante a respectiva execução, o plano deve ser globalmente reavaliado e objecto de revisão no decurso -/
theorem Spent_21830 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings