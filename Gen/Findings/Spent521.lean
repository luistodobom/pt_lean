import PtLaw.Basic
import Gen.Acts.S521
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 21/1989 art. 2 (decreto): A dívida vencida de capital e juros contratuais até 30 de Dezembro de 1988 e respectivos juros de mora até 31 de Maio de 1987, resultante de créditos directamente concedidos pela República Portuguesa, ou por esta garanti -/
theorem Spent_20948 : dateBefore 30 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 21/1989 art. 3 (decreto): 2 - Em relação ao montante referido no número anterior, e relativamente às dívidas vencidas até 31 de Maio de 1987, a primeira amortização será paga em 31 de Maio de 1997 e a última em 30 de Novembro de 2006. 3 - Em rela -/
theorem Spent_20949 : dateBefore 15 3 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 23/1989 art. único (decreto): Fica o Governo autorizado, através do Ministério das Finanças, com possibilidade de delegação, a prorrogar até 31 de Dezembro de 1990 o prazo para a utilização do empréstimo de mil milhões de escudos à República Popular  -/
theorem Spent_20950 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 76/1989 art. 61 (decreto): 1 - Os projectos de estatutos dos institutos e museus devem ser remetidos ao reitor até 30 de Abril de 1990. 2 - A ausência da comunicação referida no número anterior determina a manutenção do regime actual. 3 - A aprova -/
theorem Spent_20951 : dateBefore 30 4 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DN 76/1989 art. 63 (decreto): O senado deve deliberar, até 31 de Dezembro de 1990, sob proposta do reitor, acerca das seguintes matérias: a) Discriminação do património da Universidade de Lisboa pela Reitoria e pelas pessoas de direito público que a  -/
theorem Spent_20952 : dateBefore 31 12 1990 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings