import PtLaw.Basic
import Gen.Acts.S668
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 202/2000 art. 9 (decreto): Até 1 de Janeiro de 2003, os veículos da categoria M(índice 1), equipados com motores de ignição por compressão, de massa máxima superior a 2000 kg, que se destinem ao transporte de mais de cinco passageiros, incluindo o -/
theorem Spent_21503 : dateBefore 1 1 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 207/2000 art. único (decreto): «3 - Durante o período de um ano a contar da data de entrada em vigor do diploma referido no número anterior, o recrutamento para a categoria de fiscal municipal de 2.ª classe pode efectuar-se de entre indivíduos com o 1 -/
theorem Spent_21504 : dateBefore 23 8 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 227/2000 art. 8 (decreto): A assembleia geral da VISEUPOLIS deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros d -/
theorem Spent_21505 : dateBefore 1 9 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 234-A/2000 art. 2 (decreto): 1 - O pessoal contratado a termo certo para o exercício de funções de auxiliar de acção educativa na administração local, seleccionado nos termos do artigo 19.º do Decreto-Lei n.º 427/89, de 7 de Dezembro, e em efectivo  -/
theorem Spent_21507 : dateBefore 1 10 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 239/2000 art. 1 (decreto): São prorrogados até 31 de Dezembro de 2001 os períodos de funcionamento em regime de instalação da Escola Superior de Gestão de Idanha-a-Nova, criada, no Instituto Politécnico de Castelo Branco, pelo n.º 2 do artigo 1.º  -/
theorem Spent_21508 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings