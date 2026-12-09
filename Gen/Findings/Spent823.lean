import PtLaw.Basic
import Gen.Acts.S823
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 165/2011 art. 1 (decreto): O período crítico no âmbito do Sistema de Defesa da Floresta contra Incêndios, no ano de 2011, vigora de 1 de Julho a 30 de Setembro, durante o qual devem ser asseguradas medidas especiais de prevenção contra incêndios f -/
theorem Spent_22014 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 165/2011 art. 2 (decreto): O intervalo de tempo durante o qual vigora o período crítico no ano de 2011, estabelecido no artigo anterior pode ser alterado se as condições meteorológicas de risco de incêndio florestal assim o justificarem. O Secretá -/
theorem Spent_22015 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 179/2011 art. 1 (decreto): O artigo 44.º da Portaria n.º 419-A/2009, de 17 de Abril, passa a ter a seguinte redacção: "Artigo 44.º [...] 1 - ... 2 - Independentemente do disposto no número anterior, até 31 de Dezembro de 2011, a parte ou sujeito p -/
theorem Spent_22016 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 180/2011 art. 10 (decreto): Até 31 de Dezembro de 2012, o operador de pontos de carregamento de acesso privativo que se encontrem em locais de estacionamento em prédios urbanos para fins residenciais, em especial em condomínios privados, pode aufer -/
theorem Spent_22017 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 184/2011 art. 23 (anexo5): Nos pedidos de apoio apresentados até 31 de Agosto de 2011, são elegíveis as despesas das operações anteriores à respectiva apresentação, desde que efectuadas a partir de 1 de Julho de 2010. -/
theorem Spent_22018 : dateBefore 31 8 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 185/2011 art. 1 (decreto): A Imprensa Nacional-Casa da Moeda, S. A. (INCM), fica autorizada, dentro do volume de emissão de moeda metálica aprovado pelo Banco Central Europeu, a cunhar, no ano de 2011, uma emissão comemorativa da moeda corrente de -/
theorem Spent_22019 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 185/2011 art. 3 (decreto): O limite da emissão comemorativa de moeda corrente a que se refere o artigo 1.º é de (euro) 1 040 000 e a INCM, dentro deste limite, é autorizada a cunhar até 12 500 moedas com acabamento BNC e até 7500 moedas com acabam -/
theorem Spent_22020 : dateBefore 6 4 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings