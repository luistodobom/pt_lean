import PtLaw.Basic
import Gen.Acts.S776
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 17/2009 art. 42 (decreto): 1 - Os planos distritais de defesa da floresta contra incêndios devem estar concluídos até 31 de Dezembro de 2009 e devem ser elaborados nos termos de regulamento da Autoridade Florestal Nacional homologado pelo membro d -/
theorem Spent_21864 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 53/2009 art. 1 (decreto): Em derrogação ao disposto no n.º 1 do artigo 19.º-B do Regulamento da Pesca nas Águas Interiores não Oceânicas do Rio Tejo, aprovado pela Portaria n.º 569/90, de 19 de Julho, aditado pela Portaria n.º 618/2006, de 23 de  -/
theorem Spent_21865 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 31/2009 art. 1 (decreto): 1 - É prorrogado o âmbito de vigência do Decreto-Lei n.º 48/2008, de 13 de Março, até 31 de Dezembro de 2009. 2 - Em relação aos contratos abrangidos pelo número anterior, sempre que, nos termos do regime excepcional ali -/
theorem Spent_21866 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 33/2009 art. 3 (decreto): 1 - São aprovados os Estatutos da Arsenal do Alfeite, S. A., constantes do anexo i do presente decreto-lei e do qual faz parte integrante. 2 - O presente decreto-lei constitui título bastante para efeitos de registo dos  -/
theorem Spent_21867 : dateBefore 10 2 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 33/2009 art. 7 (decreto): 1 - O capital social é de (euro) 32 400 000 e é integralmente subscrito e realizado pelo Estado. 2 - Dentro do prazo previsto no n.º 4 do artigo 3.º para realização da primeira assembleia geral é realizada a parcela de ( -/
theorem Spent_21868 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings