import PtLaw.Basic
import Gen.Acts.S030
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 216/2012 art. 10 (corpo): As federações desportivas que pretendam beneficiar do regime de comparticipação do Estado a que se refere o artigo 5.º a partir de 1 de janeiro de 2013 no respeitante a espetáculos desportivos realizados na via pública,  -/
theorem Spent_17689 : dateBefore 1 1 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 138/2012 art. 8 (decreto): O modelo de carta de condução aprovado pelo Decreto-Lei n.º 45/2005, de 23 de fevereiro, na redação dada pelo Decreto-Lei n.º 174/2009, de 3 de agosto, mantém-se em vigor para as cartas de condução emitidas até 2 de jane -/
theorem Spent_17690 : dateBefore 2 1 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 138/2012 art. 11 (decreto): Os veículos de exame para as categorias BE, C1, C, C1E, CE, D1, D1E, D e DE que não cumpram os critérios mínimos fixados na secção II da parte III do anexo VII do RHLC, licenciados até 18 de julho de 2008, podem continua -/
theorem Spent_17691 : dateBefore 30 9 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 111/2012 art. 47 (corpo): 1 - É revogado o Decreto-Lei n.º 86/2003, de 26 de abril, sem prejuízo da manutenção em vigor do despacho n.º 13208/2003, publicado na 2.ª série no Diário da República de 7 de julho de 2003, até à determinação de nova ta -/
theorem Spent_17692 : dateBefore 7 7 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 257/2012 art. 9 (corpo): Sem prejuízo do disposto no artigo anterior, os produtos têxteis colocados no mercado antes de 8 de maio de 2012 podem continuar a ser disponibilizados no mercado até 9 de novembro de 2014. -/
theorem Spent_17693 : dateBefore 9 11 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 27/2012 art. 17 (corpo): O Centro de Genética Médica Doutor Jacinto Magalhães, previsto no n.º 2 do artigo 2.º do Decreto-Lei n.º 271/2007, de 26 de Junho, mantém-se, transitoriamente, até 31 de Dezembro de 2012, com a natureza de serviço descon -/
theorem Spent_17694 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings