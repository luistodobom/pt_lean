import PtLaw.Basic
import Gen.Acts.S481
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 293/1986 art. 6 (decreto): 1 - Deixa de ter curso legal e perde o seu poder liberatório, a partir de 31 de Dezembro de 1986, a moeda de 1$00 de liga de bronze criada pelo Decreto-Lei n.º 49167, de 4 de Agosto de 1969. 2 - A troca da moeda referida -/
theorem Spent_20847 : dateBefore 30 6 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 293-C/1986 art. 8 (decreto): 2 - Em resultado do disposto no número anterior, a portaria referida no artigo 1.º fixará os prazos limites a estabelecer relativamente àquele ano lectivo. 3 - Para o ano lectivo de 1986-1987 o prazo a que se refere o n. -/
theorem Spent_20848 : dateBefore 12 9 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 320/1986 art. 15 (decreto): 3 - Até estarem concluídos os trabalhos de transição a que se referem os artigos 10.º e 47.º, o director será livremente nomeado pelo reitor, por períodos de três anos, de entre professores catedráticos em efectividade d -/
theorem Spent_20849 : dateBefore 9 9 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 43/1986 art. 7 (decreto): Até à entrada em vigor do Código de Processo Penal, cuja elaboração é autorizada pela presente lei, promover-se-á a revisão do Código Penal (Parte especial). Aprovada em 25 de Julho de 1986. O Presidente da Assembleia da -/
theorem Spent_20850 : dateBefore 8 9 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings