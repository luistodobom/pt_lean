import PtLaw.Basic
import Gen.Acts.S421
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 92/1982 art. 1 (decreto): As pensões regulamentares de invalidez e velhice do regime geral com início até 31 de Dezembro de 1981 são actualizadas para o valor que resulta da aplicação de um aumento de 19% ao respectivo quantitativo mensal, salvo  -/
theorem Spent_20668 : dateBefore 31 12 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1123/1982 art. 13 (decreto): Este reembolso só poderá fazer-se na estação competente, ficando sujeita cada impressão ao desconto da taxa para o efeito estabelecida no tarifário, se apresentada para esse fim até ao dia útil seguinte ao indicado na ma -/
theorem Spent_20669 : dateBefore 10 11 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 275/1982 art. 2 (decreto): Os desalojados que em 1 de Janeiro de 1983 tenham idade igual ou superior a 57 anos e preencham os requisitos previstos neste despacho terão acesso ao presente regime de apoio social enquanto não preencherem as condições -/
theorem Spent_20670 : dateBefore 1 1 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 476/1982 art. 4 (decreto): 1 - A partir de 1 de Janeiro de 1983, as firmas importadoras ou utilizadoras de diclorodifluormetano e de triclorofluormetano deverão manter um registo actualizado das quantidades importadas, adquiridas e em armazém daqu -/
theorem Spent_20671 : dateBefore 1 1 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 479/1982 art. 43 (decreto): 2 - ... 3 - O produto da venda de impressos, efectuada através das tesourarias da Fazenda Pública ou de quaisquer outros serviços oficiais, será por estes depositado na Caixa Geral de Depósitos ou suas dependências, à or -/
theorem Spent_20672 : dateBefore 13 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings