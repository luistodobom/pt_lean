import PtLaw.Basic
import Gen.Acts.S566
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 24/1993 art. 2 (decreto): A realização do aumento de capital será efectuada, integralmente em escudos, em cinco anuidades iguais, num valor equivalente a US$ 723800, a primeira até 1 de Fevereiro de 1993 e as seguintes entre 1 de Agosto e 1 de Fe -/
theorem Spent_21126 : dateBefore 1 2 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 24/1993 art. 3 (decreto): A competência atribuída ao Ministro das Finanças pelo artigo 3.º do Decreto-Lei n.º 46976, de 27 de Abril de 1966, abrange todos os encargos inerentes à realização da participação de Portugal no capital social da Socieda -/
theorem Spent_21127 : dateBefore 27 4 1966 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 4/1993 art. 24 (decreto): 1 - ... a) ... b) Após o internato complementar, quando iniciado antes de 1 de Janeiro de 1989, até à aceitação do lugar de assistente. 2 - Os contratos dos internos que tenham iniciado o internato complementar a partir  -/
theorem Spent_21129 : dateBefore 1 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 39/1993 art. 12-A (decreto): PORTUCEL, SGPS, deverá enviar trimestralmente aos Ministérios das Finanças e da Indústria e Energia elementos relativos à situação económica e financeira das sociedades participadas e ao controlo dessas mesmas sociedades -/
theorem Spent_21130 : dateBefore 20 1 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 202/1993 art. 12 (decreto): 1 - ... a) ... b) ... c) ... d) ... e) ... f) ... 2 - ... 3 - As despesas referidas são elegíveis até aos seguintes custos máximos por hectare: a) Pomóideas - 1500 contos, quando em forma livre, e 2300 contos, quando em  -/
theorem Spent_21131 : dateBefore 12 1 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 42/1993 art. único (decreto): 1 - A comissão liquidatária do Centro Coordenador do Trabalho Portuário de Lisboa, instituída pelo Decreto-Lei n.º 100/92, de 28 de Maio, mantém-se em funções até à apresentação da conta final de liquidação, o que deverá -/
theorem Spent_21132 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings