import PtLaw.Basic
import Gen.Acts.S360
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 212/1979 art. 86 (decreto): 1 - Por pessoa ... 2$50 2 - Por motociclos, velocípedes e veículos de tracção animal, incluindo o condutor ... 5$00 3 - Por automóvel ligeiro de aluguer, incluindo o condutor ... 5$00 4 - Por automóvel ligeiro particular -/
theorem Spent_20453 : dateBefore 17 4 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 209/1979 art. 115 (decreto): O serviço desempenhado na Escola Prática de Polícia nas funções de instrutor ou de adjunto de instrutor durante, pelo menos, um ano lectivo é considerado, para efeitos de admissão aos cursos de promoção, como equivalente -/
theorem Spent_20454 : dateBefore 18 4 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 217/1979 art. 5 (decreto): 1 - O prazo de amortização será, em princípio, de quinze anos, podendo, contudo, ser alargado para vinte ou vinte e cinco anos, tendo em atenção o montante do empréstimo, a taxa de juro aplicada e os rendimentos do mutuá -/
theorem Spent_20455 : dateBefore 17 4 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 13/1979 art. 2 (decreto): Art. 5.º Durante o ano lectivo de 1978-1979, a criação de novos jardins-de-infância do sistema público de educação pré-escolar é objecto de coordenação entre o Ministério da Educação e Investigação Científica e o Ministé -/
theorem Spent_20456 : dateBefore 10 4 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings