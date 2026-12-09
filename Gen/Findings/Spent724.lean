import PtLaw.Basic
import Gen.Acts.S724
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 310/2005 art. 15 (decreto): O pagamento das taxas pelos serviços prestados tem início no ano de 2006, devendo efectuar-se nos termos do artigo 12.º -/
theorem Spent_21708 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 81/2005 art. 23 (decreto): Deverá a Câmara Municipal de Ponte de Lima, como operador dos processos de exploração da lixeira municipal e seu encerramento definitivo como aterro sanitário, cumprir as determinações constantes do respectivo projecto d -/
theorem Spent_21709 : dateBefore 24 5 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 362/2005 art. 36 (decreto): 1 - ... 2 - ... 3 - ... 4 - ... 5 - ... 6 - ... 7 - ... 8 - Pode ser definida uma distância mínima entre as válvulas ou paredes dos reservatórios de GPL e áreas sensíveis, até 40 m, mediante parecer do Serviço Nacional d -/
theorem Spent_21710 : dateBefore 18 2 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 23/2005 art. 18 (decreto): As normas de controlo no âmbito do presente diploma são propostas pelo IFADAP/INGA, após ouvidas as entidades directamente envolvidas, o mais tardar até 31 de Outubro de 2005. -/
theorem Spent_21711 : dateBefore 31 10 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings