import PtLaw.Basic
import Gen.Acts.S022
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 203/2004 art. 29 (corpo): 1 - Sem prejuízo do disposto no número seguinte, a regulamentação do presente diploma é publicada no prazo de 180 dias. 2 - Os programas de formação são estabelecidos nos seguintes prazos: a) O programa de formação do an -/
theorem Spent_17638 : dateBefore 30 9 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 175/2004 art. 12 (corpo): 1 - O património do Estado que se encontre afecto ao desempenho das atribuições e competências das escolas a que se refere o artigo 3.º do Decreto-Lei n.º 99/2001, de 28 de Março, passa a integrar o património das univer -/
theorem Spent_17639 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 232/2005 art. 24 (corpo): A idade para o reconhecimento do direito ao complemento solidário para idosos é fixada nos termos seguintes: a) Igual ou superior a 80 anos, no ano de 2006; b) Igual ou superior a 70 anos, no ano de 2007; c) Igual ou sup -/
theorem Spent_17640 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 42/2005 art. 44 (corpo): 1 - É revogado o artigo 68.º do Decreto n.º 18717, de 2 de Agosto de 1930 (Estatuto da Instrução Universitária). 2 - É revogado o Decreto-Lei n.º 173/80, de 29 de Maio. 3 - Para os cursos que se encontrem organizados em  -/
theorem Spent_17641 : dateBefore 2 8 1930 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 229/2005 art. 6 (decreto): 1 - Os subscritores da Caixa Geral de Aposentações que até 31 de Dezembro de 2005 reúnam as condições para passagem à disponibilidade ou de aposentação fixadas nos regimes alterados pelo presente decreto-lei podem passar -/
theorem Spent_17642 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 158/2005 art. 33 (corpo): As convenções celebradas até 1 de Outubro de 2005 mantêm-se em vigor até à publicação da portaria referida no n.º 3 do artigo 17.º, a qual define os prazos e modo da respectiva renegociação. -/
theorem Spent_17643 : dateBefore 1 10 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings