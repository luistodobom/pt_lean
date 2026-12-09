import PtLaw.Basic
import Gen.Acts.S389
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 409/1980 art. 22 (decreto): 1 - A direcção do Museu de D. Diogo de Sousa será transitoriamente assegurada pela Comissão Instaladora nomeada pelo despacho de 6 de Dezembro de 1979 do Secretário de Estado da Cultura, durante o período julgado necessá -/
theorem Spent_20551 : dateBefore 6 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 438/1980 art. 1 (decreto): São prorrogados, até 31 de Dezembro de 1980, os prazos de vigência dos Decretos-Leis n.os 37375 e 37402, respectivamente de 13 de Abril e 6 de Maio de 1949, que determinaram a aplicação da pauta mínima às mercadorias cla -/
theorem Spent_20552 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 449/1980 art. 89-A (decreto): 1 - Nas 1.ª e 2.ª classes dos quadros a que se refere o n.º 1 do artigo 40.º do presente diploma será aditado ao número de ajudantes determinado segundo a regra do seu n.º 3 o número de vagas suficientes para nelas ficar -/
theorem Spent_20553 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 455/1980 art. 12 (decreto): O veículos automóveis importados definitivamente em qualquer das ex-colónias portuguesas até 31 de Dezembro de 1976 e que sejam propriedade de cidadãos nacionais que antes da data da independência desses territórios ali  -/
theorem Spent_20555 : dateBefore 31 12 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 455/1980 art. 20 (decreto): 1 - A importação dos veículos automóveis adquiridos em país estrangeiro, até 31 de Dezembro de 1978, por desalojados das ex-colónias portuguesas, cujos processos de legalização aduaneira ainda se encontrem pendentes nas  -/
theorem Spent_20556 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings