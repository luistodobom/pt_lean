import PtLaw.Basic
import Gen.Acts.S203
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 48856/1969 art. único (decreto): Considera-se abrangida pelo disposto no artigo 1.º do Decreto-Lei n.º 45561, de 13 de Fevereiro de 1964, a obra de prolongamento da Avenida da Liberdade até à Avenida de Ceuta, a executar pela Câmara Municipal de Lisboa. -/
theorem Spent_19734 : dateBefore 3 2 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48861/1969 art. 1 (decreto): Aos indivíduos que até 31 de Dezembro de 1968 tenham faltado à junta de recrutamento, à incorporação ou tenham deixado de praticar quaisquer dos actos que condicionam o alistamento, não serão aplicadas as sanções previst -/
theorem Spent_19736 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48879/1969 art. 5 (decreto): Até 31 de Dezembro de 1971 pode ser atribuída a médicos que não tenham frequentado os internatos, mas só para efeito de concursos da carreira médico-hospitalar, equiparação aos diversos graus do internato, em termos a es -/
theorem Spent_19737 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48881/1969 art. único (decreto): A redução do imposto de camionagem devido pelos transportes de mercadorias licenciados nos termos do disposto nos artigos 42.º e 43.º do Decreto n.º 46066, de 7 de Dezembro de 1964, será, nos anos de 1969 e 1970, de 40 p -/
theorem Spent_19738 : dateBefore 31 12 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48892/1969 art. 3 (decreto): Sem prejuízo do cumprimento das condições referidas no artigo anterior, o Alumínio Português (Angola), S. A. R. L., assegurará às acções adquiridas pela província de Angola o pagamento de um juro intercalar de 5 por cent -/
theorem Spent_19739 : dateBefore 4 3 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings