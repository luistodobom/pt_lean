import PtLaw.Basic
import Gen.Acts.S777
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 165-A/2009 art. 1 (decreto): O artigo 27.º do Regulamento de Aplicação da Acção n.º 1.1.1, "Modernização e Capacitação das Empresas», aprovado pela Portaria n.º 289-A/2008, de 11 de Abril, passa a ter a seguinte redacção: "Artigo 27.º [...] ... a) . -/
theorem Spent_21869 : dateBefore 9 3 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 165-C/2009 art. 6 (decreto): As candidaturas serão apresentadas nas direcções regionais de agricultura e pescas (DRAP) até ao dia 31 de Março de 2009, devendo ser acompanhadas de todos os elementos indicados no formulário de candidatura. -/
theorem Spent_21870 : dateBefore 31 3 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 165-C/2009 art. 7 (decreto): 1 - As candidaturas são pontuadas de acordo com a percentagem de capacidade potencial de substituição da energia eléctrica consumida na exploração. 2 - As candidaturas devem ser aprovadas até à data de 15 de Abril de 200 -/
theorem Spent_21871 : dateBefore 15 4 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 165-C/2009 art. 8 (decreto): 1 - Os pedidos de pagamento das candidaturas aprovadas devem ser apresentados nas DRAPs até à data de 31 de Maio de 2009. 2 - O Instituto de Financiamento da Agricultura e Pescas (IFAP) deverá proceder ao pagamento dos p -/
theorem Spent_21872 : dateBefore 30 6 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 184/2009 art. 5 (decreto): O presente regime aplica-se a todos os apoios concedidos desde 1 de Janeiro de 2009 até 31 de Dezembro de 2010. Em 16 de Fevereiro de 2009. O Ministro do Ambiente, do Ordenamento do Território e do Desenvolvimento Region -/
theorem Spent_21873 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings