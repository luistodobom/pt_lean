import PtLaw.Basic
import Gen.Acts.S265
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 584/1973 art. 3 (decreto): 2. Até à mesma data serão regulados os termos em que se exercerá a orientação dos serviços médicos das instituições de previdência social pelo Ministério da Saúde. Visto e aprovado em Conselho de Ministros. - Marcello Ca -/
theorem Spent_20047 : dateBefore 6 11 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 596/1973 art. único (decreto): 3. Em matéria de impostos, o pessoal dos CTT fica, até 31 de Dezembro de 1971, em situação idêntica à do funcionalismo público. Desde esta data até 31 de Dezembro de 1975 passará a estar sujeito a 50% da tributação legal -/
theorem Spent_20048 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 610/1973 art. 120 (decreto): a) Por uma percentagem até quinze das importâncias que em cada mês devam ser aumentadas ao fundo de reserva especial das corporações e secções locais nos termos deste Regulamento. ... Marcello Caetano - Manuel Pereira Cr -/
theorem Spent_20049 : dateBefore 7 11 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings