import PtLaw.Basic
import Gen.Acts.S067
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 198-A/2014 art. 5 (decreto): 1 - A paragem é realizada após a entrada em vigor do presente diploma e inicia-se obrigatoriamente até 15 de outubro de 2014, inclusive, decorrendo por um período mínimo de 30 dias e máximo de 90 dias seguidos, conforme  -/
theorem Spent_18301 : dateBefore 15 10 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 8-A/2014 art. 13 (decreto): 1 - Os trabalhadores abrangidos pelo âmbito de aplicação do Programa podem apresentar o requerimento a que se refere o artigo 8.º entre 20 de janeiro de 2014 e 30 de abril de 2014.2 - O INA procede à elaboração do parec -/
theorem Spent_18302 : dateBefore 31 7 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 46/2015 art. 6 (corpo): 1 - O disposto no presente capítulo é aplicável até ao dia 16 de março de 2020. 2 - Na vigência do regime transitório a que se reporta o número anterior, a Ordem dos Notários envia, mensalmente, ao Instituto de Gestão Fi -/
theorem Spent_18303 : dateBefore 16 3 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings