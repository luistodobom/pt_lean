import PtLaw.Basic
import Gen.Acts.S545
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 24/1991 art. 6 (decreto): 1 - Os funcionários que tenham mudado de categoria desde 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma. 2 - No -/
theorem Spent_21013 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 163/1991 art. 6 (decreto): É estabelecido um regime transitório até 31 de Dezembro de 1993 para adaptação progressiva ao novo sistema tarifário, para as empresas actualmente com contratos com cláusulas de flexibilidade e interruptibilidade, a regu -/
theorem Spent_21014 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 7/1991/M art. 77 (anexo): 1 - O primeiro movimento de promoções não poderá ter lugar, para o pessoal a quem tiver sido aplicado o artigo 70.º, antes de Janeiro de 1991, com dispensa de selecção. 2 - O pessoal que não foi promovido a partir de 1 d -/
theorem Spent_21015 : dateBefore 1 6 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 26/1991 art. 5 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma.  -/
theorem Spent_21016 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 170/1991 art. 3 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma.  -/
theorem Spent_21017 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 177/1991 art. 3 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma.  -/
theorem Spent_21018 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/1991/M art. 12 (decreto): No ano de 1991 a aquisição e aluguer de veículos com motor destinados ao transporte de pessoas e bens, incluindo ambulâncias, pelos serviços da administração pública regional e pelas pessoas colectivas de utilidade públi -/
theorem Spent_21019 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 35/1991 art. 33 (decreto): 1 - O presente Protocolo permanecerá em vigor até expirar a Convenção Que Estabelece a Organização, datada de 5 de Outubro de 1962. 2 - Qualquer Estado que se retire da Organização ou cesse de ser membro desta, de acordo -/
theorem Spent_21020 : dateBefore 5 10 1962 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 28/1991 art. 5 (decreto): 1 - A pensão dos técnicos de orientação escolar e social que, por limite de idade ou por sua iniciativa, se aposentem até 31 de Dezembro de 1991 é calculada sobre a remuneração correspondente ao escalão seguinte ao escal -/
theorem Spent_21021 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings