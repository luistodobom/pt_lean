import PtLaw.Basic
import Gen.Acts.S324
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 67/1977 art. 2 (decreto): Art. 3.º O prazo a que se refere o artigo 11.º do mesmo diploma é alargado até final de Junho de 1977. Visto e aprovado em Conselho de Ministros. - Mário Soares - Mário Augusto Sottomayor Leal Cardia. Promulgado em 14 de -/
theorem Spent_20335 : dateBefore 14 2 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Aviso 8/1977 art. único (decreto): Nas operações de refinanciamento a realizar pela Caixa Geral de Depósitos, de acordo com o disposto na Portaria n.º 99-B/77, de 28 de Fevereiro, serão aplicadas taxas de juro correspondentes a 1% e 3% acima da taxa básic -/
theorem Spent_20336 : dateBefore 28 2 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 75-M/1977 art. 2 (decreto): Até ao fim do ano em curso, os abonos a conceder aos funcionários pertencentes aos quadros aprovados por lei serão efectuados de conta da actual verba de representação certa e permanente que passa a ser considerada de na -/
theorem Spent_20337 : dateBefore 27 2 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings