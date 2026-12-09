import PtLaw.Basic
import Gen.Acts.S729
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 194/2005 art. 4 (decreto): As despesas com a aquisição de serviços que venham a ser imprescindíveis ao desenvolvimento do Programa de Reestruturação da Administração Central do Estado, aprovado pela citada resolução, podem realizar-se, até 31 de M -/
theorem Spent_21723 : dateBefore 31 3 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 200/2005 art. 22 (decreto): 1 - Sem prejuízo do disposto na lei geral, a Portugal Vela 2007, S. A., dissolve-se pelo decurso do prazo pelo qual é constituída, entrando em liquidação no dia 1 de Janeiro de 2008. 2 - A liquidação deve estar encerrada -/
theorem Spent_21724 : dateBefore 1 7 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 202/2005 art. 22 (decreto): 1 - As explorações de bovinos já existentes à data de entrada em vigor do presente decreto-lei dispõem de um prazo até 31 de Dezembro de 2008 para concluírem a adaptação das respectivas instalações ao novo regime. 2 - No -/
theorem Spent_21725 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1187/2005 art. 1 (decreto): É prorrogada, por um período de 12 meses, até 23 de Junho de 2006, a vigência da Portaria n.º 1408/2003, de 22 de Dezembro, que aprovou o regulamento que rege a execução das medidas de emprego e formação profissional ins -/
theorem Spent_21726 : dateBefore 23 6 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 20/2005/M art. 2 (decreto): "Artigo 2.º Denominação e capital estatutário 1 - ... 2 - ... 3 - ... a) (euro) 75750000, em 2004; b) (euro) 25750000, até 31 de Maio de 2008. 4 - ...» -/
theorem Spent_21727 : dateBefore 31 5 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings