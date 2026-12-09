import PtLaw.Basic
import Gen.Acts.S197
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 48570/1968 art. 60 (decreto): O Convénio fica aberto à assinatura de qualquer governo que seja Parte Contratante do Convénio Internacional do Café de 1962, até ao dia 31 de Março de 1968, inclusive, na sede das Nações Unidas. -/
theorem Spent_19703 : dateBefore 31 3 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 48570/1968 art. 61 (decreto): O Convénio fica sujeito à aprovação, ratificação ou aceitação dos governos signatários, ou de qualquer outra Parte Contratante do Convénio Internacional do Café de 1962, de acordo com os seus respectivos processos consti -/
theorem Spent_19704 : dateBefore 30 9 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48572/1968 art. 54 (decreto): 1. Os alunos externos do ciclo preparatório que não completem 18 anos até 31 de Dezembro do respectivo ano escolar estão sujeitos à matricula nas escolas públicas, quer frequentem estabelecimentos de ensino particular, q -/
theorem Spent_19705 : dateBefore 18 7 1957 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 48572/1968 art. 208 (decreto): 1. O contrato será celebrado dentro dos quinze dias imediatos ao do recebimento da comunicação e será enviado à Direcção de Serviços com os documentos exigidos pelo artigo 4.º e seus parágrafos do Decreto-Lei n.º 26341,  -/
theorem Spent_19706 : dateBefore 7 2 1936 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings