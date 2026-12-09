import PtLaw.Basic
import Gen.Acts.S193
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48344/1968 art. único (decreto): É a Junta Autónoma dos Portos do Distrito de Angra do Heroísmo autorizada a despender nos anos de 1968 e 1969, respectivamente, as importâncias de 1300000$00 e 340463$30, ou o que se apurar como saldo, com a conclusão da -/
theorem Spent_19687 : dateBefore 31 12 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48348/1968 art. 70-A (decreto): N.º 1) "Pessoal assalariado», alínea 1 "Pessoal fabril (despacho de 23 de Outubro de 1956)»: (Durante dez meses) (ver documento original) N.º 2) "Outro pessoal assalariado» ... 14000$00 -/
theorem Spent_19688 : dateBefore 23 10 1956 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48390/1968 art. único (decreto): É prorrogado até ao final do corrente ano o período de instalação dos serviços da Assistência na Doença aos Servidores Civis do Estado, a que se refere o artigo 50.º do Decreto n.º 45688, de 27 de Abril de 1964. Publique -/
theorem Spent_19689 : dateBefore 17 5 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings