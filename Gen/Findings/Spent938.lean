import PtLaw.Basic
import Gen.Acts.S938
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 33/2021 art. 4 (decreto): O Hospital de Vila Franca de Xira, E. P. E., tem sede na sede da ARSLVT, I. P., até 31 de maio de 2021 e, a partir de 1 de junho de 2021, no estabelecimento hospitalar correspondente ao Hospital de Vila Franca de Xira, n -/
theorem Spent_22591 : dateBefore 1 6 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 9/2021/M art. 4 (decreto): Os docentes do quadro de zona pedagógica 1 e do quadro de escolas da ilha da Madeira, que se encontrem a exercer funções em regime de mobilidade em escolas da ilha do Porto Santo, há pelo menos quatro anos escolares cons -/
theorem Spent_22592 : dateBefore 31 8 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 34-A/2021 art. 2 (decreto): O artigo 2.º do Decreto-Lei n.º 46/2016, de 18 de agosto, passa a ter a seguinte redação: «Artigo 2.º [...] Os títulos de utilização privativa dos recursos hídricos para fins aquícolas em águas de transição, vigentes à d -/
theorem Spent_22593 : dateBefore 30 6 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 107/2021 art. 3 (decreto): As escolas básicas a quem foi concedida autorização excecional de funcionamento para o 1.º ciclo do ensino básico até ao final do presente ano letivo, num total de 46 (quarenta e seis), são as constantes do anexo ii à pr -/
theorem Spent_22594 : dateBefore 7 5 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 116/2021 art. 6 (decreto): A presente requisição civil produz efeitos até ao dia 28 de junho de 2021. -/
theorem Spent_22595 : dateBefore 28 6 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings