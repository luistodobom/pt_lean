import PtLaw.Basic
import Gen.Acts.S558
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 6/1992 art. 6-C (decreto): Até 30 de Junho de 1993, os encargos com pessoal resultantes da aplicação dos artigos 5.º-A e 6.º do presente diploma não são considerados para efeitos do disposto no artigo 10.º do Decreto-Lei n.º 116/84, de 6 de Abril. -/
theorem Spent_21092 : dateBefore 30 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 75/1992 art. 2 (decreto): É consignado ao Ministério da Saúde 1% do valor global da receita fiscal dos tabacos, até ao limite de 1 milhão de contos, tendo em vista o desenvolvimento de acções no domínio do rastreio, defecção precoce, diagnóstico, -/
theorem Spent_21093 : dateBefore 22 4 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 85/1992 art. 2 (decreto): Durante o prazo de seis meses a contar da data de entrada em vigor do presente diploma, poderão ser produzidos e comercializados cimentos ao abrigo das normas NP-2064 e NP-2065, na sua versão de 1983. Visto e aprovado em -/
theorem Spent_21094 : dateBefore 22 4 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 100/1992 art. 2 (decreto): 2 - Um dos vogais será nomeado após indicação do Ministro das Finanças. 3 - Os membros da comissão liquidatária perceberão pelo exercício das funções uma remuneração equivalente, respectivamente, à fixada para o presiden -/
theorem Spent_21095 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 106-B/1992 art. 33 (decreto): Até à entrada em vigor do diploma previsto no n.º 2 do artigo 29.º do presente decreto-lei consideram-se em vigor, para efeitos de promoção e progressão nas carreiras de inspector e de subinspector, as disposições consta -/
theorem Spent_21096 : dateBefore 31 5 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 106-A/1992 art. 9 (decreto): Os lugares a criar para cumprimento do disposto nos n.os 2 a 5 do artigo 18.º do Decreto-Lei n.º 323/89, de 26 de Setembro, a partir de 1 de Fevereiro de 1992 e até ao final do processo de reestruturação orgânica desenca -/
theorem Spent_21097 : dateBefore 1 2 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings