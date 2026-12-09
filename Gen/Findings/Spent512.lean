import PtLaw.Basic
import Gen.Acts.S512
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 420/1988 art. 2 (decreto): 2 - Exceptua-se do disposto no n.º 1 a importação dos produtos a que se refere o artigo 235.º do Acto de Adesão, salvo se ficarem sujeitos a um regime de vigilância nos termos da regulamentação comunitária. 3 - O regime  -/
theorem Spent_20914 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 442-A/1988 art. 14 (decreto): 1 - Os sujeitos passivos de IRS titulares de rendimentos das categorias B, C ou D que, à data da entrada em vigor do presente Código, já constem dos registos da Direcção-Geral das Contribuições e Impostos, por terem apre -/
theorem Spent_20915 : dateBefore 31 3 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 442-B/1988 art. 8 (decreto): Os sujeitos passivos de IRC que, não tendo sede nem direcção efectiva em território português nele disponham, à data da entrada em vigor do Código, de estabelecimento estável, optem, nos termos do n.º 2 do seu artigo 7.º -/
theorem Spent_20916 : dateBefore 1 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 442-B/1988 art. 22 (decreto): 1 - Os sujeitos passivos de IRC que, à data da entrada em vigor do respectivo Código, já constem dos registos da Direcção-Geral das Contribuições e Impostos, por virtude de tributação nos impostos agora abolidos, são dis -/
theorem Spent_20917 : dateBefore 31 3 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 442-C/1988 art. 3 (decreto): As isenções temporárias que tenham sido concedidas ao abrigo de disposições do Código da Contribuição Predial e do Imposto sobre a Indústria Agrícola, aprovado pelo Decreto-Lei n.º 45104, de 1 de Julho de 1963, e demais  -/
theorem Spent_20918 : dateBefore 1 7 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 442-C/1988 art. 9 (decreto): Até à entrada em vigor da nova legislação que as regulamente, a organização e conservação das matrizes será feita por aplicação das correspondentes normas do Código da Contribuição Predial e do Imposto sobre a Indústria  -/
theorem Spent_20919 : dateBefore 1 7 1963 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 444/1988 art. 46 (decreto): O plano de actividades da Universidade Aberta para o remanescente do ano de 1988, discriminando os correspondentes encargos, deverá ser apresentado pelo reitor ao Ministro da Educação 60 dias após a data da publicação do -/
theorem Spent_20920 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings