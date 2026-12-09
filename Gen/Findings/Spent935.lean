import PtLaw.Basic
import Gen.Acts.S935
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 20/2021 art. 1 (decreto): As embalagens individuais de cigarros que tenham aposta a segunda estampilha especial de 2020, aprovada pela Portaria n.º 350/2020, de 7 de abril, podem ser objeto de comercialização e venda ao público até 31 de dezembro -/
theorem Spent_22561 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 28/2021 art. 6 (decreto): É prorrogado até 30 de junho de 2021 o prazo para apresentação das contas relativas ao ano de 2020 aos serviços do Instituto da Segurança Social, I. P. -/
theorem Spent_22562 : dateBefore 30 6 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 28/2021 art. 7 (decreto): É prolongada até 30 de junho de 2021 a vigência da Linha de Apoio ao Setor Social COVID-19. -/
theorem Spent_22563 : dateBefore 30 6 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 32/2021 art. 7 (decreto): O presidente da ANEPC suspende a credenciação e determina a sua cassação quando verifique que os técnicos credenciados deixam de reunir os requisitos exigidos para a credenciação, até que se verifique a resolução das cau -/
theorem Spent_22564 : dateBefore 4 2 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 63/2021 art. 17 (decreto): 1 - O presente Protocolo está aberto à assinatura de todos os Estados Membros Contratantes de 29 de junho de 2016 até 29 de junho de 2017 no Conselho da União Europeia em Bruxelas. 2 - O presente Protocolo está sujeito a -/
theorem Spent_22565 : dateBefore 29 6 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 33/2021 art. 35 (anexo3): No ano de 2016, excecionalmente, os n.os 5, 6 e 7 do artigo 15.º não são aplicáveis. -/
theorem Spent_22566 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 3-E/2021 art. 2 (decreto): É prorrogada a vigência do Decreto n.º 3-A/2021, de 14 de janeiro, na sua redação atual, até às 23:59 h do dia 1 de março de 2021. -/
theorem Spent_22567 : dateBefore 1 3 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 3-E/2021 art. 3 (decreto): Sem prejuízo do disposto nos artigos 5.º e 6.º do presente decreto, a vigência do Decreto n.º 3-D/2021, de 29 de janeiro, na redação dada pelo presente decreto, é prorrogada até às 23:59 h do dia 1 de março de 2021. -/
theorem Spent_22568 : dateBefore 1 3 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 1-A/2021 art. 3 (decreto): São abrangidos pelo presente decreto regulamentar os pensionistas de invalidez, velhice e sobrevivência do sistema de segurança social e os pensionistas por aposentação, reforma e sobrevivência do regime de proteção soci -/
theorem Spent_22569 : dateBefore 1 1 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1/2021/A art. 1 (decreto): A alínea c) do artigo 2.º do Decreto Legislativo Regional n.º 23/89/A, de 20 de novembro, é suspensa até 31 de dezembro de 2021. -/
theorem Spent_22570 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings