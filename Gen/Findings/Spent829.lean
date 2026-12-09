import PtLaw.Basic
import Gen.Acts.S829
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 1/2012/A art. 12 (decreto): 1 - Até à entrada em vigor da Portaria referida no n.º 4 do artigo 4.º, aplica-se, com as necessárias adaptações, o disposto na Portaria n.º 81/2002, de 29 de agosto. 2 - As licenças emitidas em 2010 ao abrigo do artigo  -/
theorem Spent_22044 : dateBefore 1 1 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 3/2012/A art. 27 (decreto): Fica suspensa durante o ano de 2012 a aplicação da Portaria n.º 87/2010, de 8 de setembro, relativamente à comparticipação das famílias pela utilização dos serviços de ama, creches, jardins-de-infância, nas vertentes de  -/
theorem Spent_22045 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 6/2012 art. 3 (decreto): 1 - A vigência do n.º 1 do artigo 15.º do Decreto-Lei n.º 117/2010, de 25 de Outubro, prevista no artigo 34.º do mesmo diploma, é suspensa até 1 de Janeiro de 2013. 2 - A suspensão prevista no número anterior reporta os  -/
theorem Spent_22046 : dateBefore 1 1 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 4/2012/A art. 31 (decreto): 1 - As entidades conservadoras de elevadores (ECE) existentes à data da publicação do presente diploma mantêm o seu reconhecimento até final da validade do respetivo certificado, podendo desempenhar as funções atribuídas -/
theorem Spent_22047 : dateBefore 1 7 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 4/2012/A art. 32 (decreto): Até 31 de dezembro de 2012 as inspeções previstas no artigo 21.º podem ser realizadas por qualquer das seguintes entidades: a) Serviços inspetivos da administração regional autónoma competente em matéria de energia; b) E -/
theorem Spent_22048 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 24/2012 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2012, duas emissões comemorativas da moeda corrente -/
theorem Spent_22049 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 24/2012 art. 3 (decreto): O limite de emissão de cada uma das moedas correntes a que se refere o artigo 1.º é de (euro) 1 040 000 e a INCM, dentro deste limite, é autorizada a cunhar até 10 000 moedas com acabamento BNC e até 10 000 moedas com ac -/
theorem Spent_22050 : dateBefore 6 1 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings