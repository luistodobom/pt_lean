import PtLaw.Basic
import Gen.Acts.S853
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 151-A/2013 art. 1 (decreto): 1 - O presente decreto-lei aprova um regime excecional de regularização de dívidas de natureza fiscal, bem como de dívidas à segurança social, cujo prazo legal de cobrança tenha terminado até 31 de agosto de 2013. 2 - O  -/
theorem Spent_22131 : dateBefore 31 8 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 151-A/2013 art. 8 (decreto): 1 - O contribuinte poderá beneficiar das condições de regularização do presente decreto-lei no caso de, até 20 de dezembro de 2013, antecipar o pagamento, no todo ou em parte, do valor das prestações enquadradas em quais -/
theorem Spent_22132 : dateBefore 20 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 151-A/2013 art. 9 (decreto): Nos casos em que o pagamento do valor em falta dependa de prévia liquidação da administração fiscal, a aplicação do regime previsto no presente decreto-lei depende ainda do cumprimento das correspondentes obrigações decl -/
theorem Spent_22133 : dateBefore 15 11 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 335-A/2013 art. 2 (decreto): 1. Para efeitos do disposto no n.º 2 do artigo 6.º e do artigo 7.º do Decreto-Lei n.º 112/2011, de 29 de novembro, na redação dada pelo Decreto-Lei n.º 34/2013, de 27 de fevereiro, os países de referência são a Eslovénia -/
theorem Spent_22134 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 78/2013 art. 2 (decreto): A Lei n.º 54/2005, de 15 de novembro, deve ser revista até 1 de julho de 2014, definindo-se os requisitos e prazos necessários para a obtenção do reconhecimento de propriedade sobre parcelas de leitos ou margens das água -/
theorem Spent_22135 : dateBefore 1 7 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 79/2013 art. 1 (decreto): O artigo 57.º da Lei n.º 91/95, de 2 de setembro, alterada pelas Leis n.os 165/99, de 14 de setembro, 64/2003, de 23 de agosto, e 10/2008, de 20 de fevereiro, passa a ter a seguinte redação: "Artigo 57.º Prazos 1 - Para  -/
theorem Spent_22136 : dateBefore 30 6 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 79/2013 art. 2 (decreto): 1 - A Lei n.º 91/95, de 2 de setembro, deve ser revista até 31 de dezembro de 2014. 2 - A revisão prevista no número anterior deve ser precedida da identificação dos condicionalismos legais existentes relativamente ao pr -/
theorem Spent_22137 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings