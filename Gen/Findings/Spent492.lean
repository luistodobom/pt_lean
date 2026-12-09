import PtLaw.Basic
import Gen.Acts.S492
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 202/1987 art. 22 (decreto): 8 - Os reembolsos de imposto, quando devidos, deverão ser efectuados pela Direcção-Geral das Contribuições e Impostos até ao fim do 3.º mês seguinte ao da apresentação do pedido, findo o qual acrescerão à quantia a resti -/
theorem Spent_20879 : dateBefore 5 8 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 15/1987 art. 5 (decreto): O Governo apresentará à Assembleia da República até 31 de Dezembro de 1988 uma proposta de revisão da presente lei, relativa aos anos de 1989 a 1991, não podendo o montante global dos encargos orçamentais relativos ao co -/
theorem Spent_20880 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 15/1987 art. 7 (decreto): 2 - O início da vigência da presente lei determina a imediata revogação da Lei n.º 34/86, de 2 de Setembro. 3 - Sem prejuízo do disposto no número anterior, mantêm-se todos os efeitos que a lei revogada tiver produzido a -/
theorem Spent_20881 : dateBefore 18 5 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings