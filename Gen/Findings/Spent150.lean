import PtLaw.Basic
import Gen.Acts.S150
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46157/1965 art. 1 (decreto): A fim de financiar empreendimentos considerados no Plano Intercalar de Fomento para 1965-1967, aprovado pela Lei n.º 2123, de 14 de Dezembro de 1964, e de harmonia com o disposto no Decreto-Lei n.º 46152, de 11 de Janeir -/
theorem Spent_19203 : dateBefore 11 1 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46157/1965 art. 4 (decreto): § único. O 1.º semestre de juros vence-se pela totalidade, mas, se a subscrição dos títulos se realizar em data posterior a 1 de Fevereiro de 1965, o seu preço será acrescido dos juros contados desde esta data até à da s -/
theorem Spent_19204 : dateBefore 1 2 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46157/1965 art. 5 (decreto): Com vista à estabilização das cotações dos títulos deste empréstimo poderá ser criado um fundo de compra destinado à aquisição de títulos desde a data da emissão do empréstimo até 30 de Novembro de 1970, não devendo o ca -/
theorem Spent_19205 : dateBefore 30 11 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46161/1965 art. único (decreto): É a Direcção-Geral dos Serviços Hidráulicos autorizada a despender no ano de 1965 a importância de 360000$00, ou a que se apurar como saldo da empreitada de construção do molhe da Senhora da Guia, no porto de Vila do Con -/
theorem Spent_19206 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46162/1965 art. 2 (decreto): Como consequência da prorrogação a que se refere o artigo anterior, fica a Junta das Construções para o Ensino Técnico e Secundário autorizada a despender no ano de 1965, com pagamentos relativos à mencionada obra, a qua -/
theorem Spent_19207 : dateBefore 31 12 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 46163/1965 art. 221 (decreto): Os funcionários que tenham prestado serviço contínuo, nas qualidades indicadas no § 1.º do artigo 214.º, durante quatro anos nas províncias ultramarinas têm direito a licença graciosa de noventa dias. Publique-se e cumpr -/
theorem Spent_19208 : dateBefore 19 1 1965 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 46183/1965 art. 1 (decreto): São isentos de direitos de importação e de todas as imposições de carácter local durante o prazo de dois anos, contados a partir da data da entrada em vigor do presente diploma, os produtos incluídos na lista, que segue  -/
theorem Spent_19209 : dateBefore 13 2 1940 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings