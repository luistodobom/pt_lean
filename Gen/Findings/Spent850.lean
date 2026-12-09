import PtLaw.Basic
import Gen.Acts.S850
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 94/2013 art. 2 (decreto): É prorrogado, até 31 de julho de 2015, o período de vigência do Decreto-Lei n.º 89/2010, de 21 de julho. -/
theorem Spent_22119 : dateBefore 31 7 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 236/2013 art. 2 (decreto): 1 - É revogado o despacho n.º 26689/2005, de 5 de dezembro, publicado no Diário da República, 2.ª série, n.º 247, de 27 de dezembro de 2005, que aprovou o Regulamento do Sistema de Incentivos a Projetos de Modernização d -/
theorem Spent_22120 : dateBefore 27 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 25-A/2013/M art. 7 (decreto): As cessões previstas nos artigos 2º e 3º caducam caso não seja possível proceder-se à assinatura do contrato administrativo referido no artigo 2º e ao pagamento da contrapartida por parte do Estado referido no artigo 6º, -/
theorem Spent_22121 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 241/2013 art. 2 (decreto): As placas de sinalização existentes à data de entrada em vigor da presente portaria, que não correspondam aos modelos constantes do anexo I, devem ser progressivamente substituídas até 31 de maio de 2015. -/
theorem Spent_22122 : dateBefore 31 5 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 108/2013 art. 82 (decreto): 1 - Os quantitativos das taxas e a estrutura tarifária praticados, nos termos dos diplomas legais e regulamentares anteriores, inclusive nos termos dos Decretos Legislativos Regionais, mantêm-se em vigor até à sua altera -/
theorem Spent_22123 : dateBefore 29 7 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings