import PtLaw.Basic
import Gen.Acts.S794
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 55/2010 art. 4 (decreto): 1 - O relatório único é entregue por meio informático, durante o período de 16 de Março a 15 de Abril do ano seguinte àquele a que respeita. 2 - O conteúdo desenvolvido do relatório único, a que se refere o n.º 2 do arti -/
theorem Spent_21943 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 60/2010 art. 5 (decreto): 1 - Os cartões têm uma validade de três anos, devendo ser substituídos quando expire o seu prazo de validade ou quando se verifique qualquer alteração nos elementos deles constantes, sendo obrigatoriamente recolhidos qua -/
theorem Spent_21944 : dateBefore 11 1 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 61/2010 art. 1 (decreto): Em derrogação ao disposto no n.º 1 do artigo 19.º-B do Regulamento da Pesca nas Águas Interiores não Oceânicas do Rio Tejo, aprovado pela Portaria n.º 569/90, de 19 de Julho, aditado pela Portaria n.º 618/2006, de 23 de  -/
theorem Spent_21945 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 2/2010/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Vice-Presidente do Governo Regional, poderão ser constituídos fundos de maneio, por conta das dotações inscrit -/
theorem Spent_21946 : dateBefore 31 1 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 99/2010 art. 10 (decreto): É prorrogada até 31 de Dezembro de 2010 a vigência do apoio previsto no artigo 4.º da Portaria n.º 130/2009, de 30 de Janeiro. -/
theorem Spent_21947 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings