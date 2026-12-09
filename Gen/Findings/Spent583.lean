import PtLaw.Basic
import Gen.Acts.S583
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 106/1994 art. 1 (decreto): As empresas obrigadas por lei à consolidação de contas, nos termos do Decreto-Lei n.º 238/91, de 2 de Julho, e das disposições aplicáveis do Código das Sociedades Comerciais, poderão apresentar e apreciar, até 31 de Maio -/
theorem Spent_21183 : dateBefore 31 5 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 15/1994 art. 10 (decreto): Relativamente às infracções praticadas até 16 de Março, inclusive, a pena de prisão aplicada em medida não superior a três anos a delinquentes com menos de 21 anos, à data da prática do crime, ou com 70 ou mais anos, em  -/
theorem Spent_21185 : dateBefore 25 4 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 15/1994 art. 14 (decreto): Sem prejuízo das normas do registo criminal, são cancelados todos os registos relativos a transgressões, contravenções e contra-ordenações por violação de normas do Código da Estrada e legislação complementar cometidas a -/
theorem Spent_21186 : dateBefore 16 3 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 124/1994 art. 7 (decreto): 1 - É revogado o Decreto-Lei n.º 261-A/91, de 25 de Julho, salvo no que se refere aos n.os 1 a 3 do artigo 7.º e artigo 8.º, que se mantêm em vigor, nas Regiões Autónomas da Madeira e dos Açores, até à data de entrada em -/
theorem Spent_21187 : dateBefore 27 4 1934 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 133/1994 art. 3 (decreto): Fica a JAE excepcionalmente autorizada a proceder, até 31 de Dezembro de 1994, a ajuste directo de trabalhos cuja estimativa de custo global, não considerando o IVA, seja inferior a 150 milhões de escudos, mediante consu -/
theorem Spent_21188 : dateBefore 31 12 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings