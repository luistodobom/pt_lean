import PtLaw.Basic
import Gen.Acts.S025
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 357-C/2007 art. 50 (corpo): 1 - As sociedades gestoras constituídas e registadas na CMVM à data da publicação do presente decreto-lei procedem à adaptação dos respectivos estatutos até 30 de Junho de 2008, de modo a dar acolhimento às alterações po -/
theorem Spent_17650 : dateBefore 30 6 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 187/2007 art. 97 (decreto): O disposto no artigo 12.º do Decreto Regulamentar n.º 37/90, de 27 de Novembro, quanto à lei reguladora dos prazos de garantia, apenas é aplicável relativamente aos pedidos de pagamento retroactivo de contribuições apres -/
theorem Spent_17651 : dateBefore 31 12 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 8/2007 art. 20 (corpo): 1 - O registo da transformação de um estabelecimento individual de responsabilidade limitada em sociedade unipessoal por quotas e os registos de actualização decorrentes dessa transformação são gratuitos, desde que sejam -/
theorem Spent_17652 : dateBefore 30 6 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 9/2007 art. 4 (decreto): Os municípios que dispõem de mapas de ruído à data de publicação do presente decreto-lei devem proceder à sua adaptação, para efeitos do disposto no artigo 7.º do Regulamento Geral do Ruído, até 31 de Dezembro de 2007. -/
theorem Spent_17653 : dateBefore 31 12 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 287/2007 art. 1 (decreto): É aprovado o enquadramento nacional de sistemas de incentivos ao investimento nas empresas, doravante designado por enquadramento nacional, que define as condições e as regras a observar pelos sistemas de incentivos ao i -/
theorem Spent_17654 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 70/2008 art. 36 (corpo): 1 - É revogado o Decreto-Lei n.º 305/97, de 11 de Novembro.2 - O Regulamento da Comissão da Carteira Profissional de Jornalista, aprovado em 22 de Abril de 1996 e publicado na 2.ª série do Diário da República de 4 de Ju -/
theorem Spent_17655 : dateBefore 4 7 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings