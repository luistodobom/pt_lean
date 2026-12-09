import PtLaw.Basic
import Gen.Acts.S321
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 899/1976 art. 7 (decreto): 1 - O pessoal ingressado no quadro até à data da publicação deste diploma, vindo da situação de licença ilimitada, será abrangido pelas disposições do artigo 2.º se, existindo vaga naquela data, contar mais de três anos  -/
theorem Spent_20319 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 898/1976 art. 2 (decreto): Até à publicação da legislação sobre o transporte escolar continuarão a existir bilhetes para estudantes, nos termos que constavam do artigo 154.º do Regulamento de Transportes em Automóveis, aprovado pelo Decreto n.º 37 -/
theorem Spent_20320 : dateBefore 31 12 1948 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 11/1976 art. 2 (decreto): 1. O Governo elaborará o Orçamento Geral do Estado e promoverá a sua execução de harmonia com a presente lei, o Plano e demais legislação aplicável. 2. O Orçamento será revisto até 30 de Junho de 1977, de acordo com uma  -/
theorem Spent_20322 : dateBefore 30 6 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 11/1976 art. 5 (decreto): 1. O orçamento da previdência social será elaboborado e executado de harmonia com as linhas fundamentais aprovadas nos termos do artigo 1.º 2. O orçamento da previdência social será revisto até 30 de Junho de 1977, de ac -/
theorem Spent_20323 : dateBefore 30 6 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 6/1976 art. 1 (decreto): Fica o Governo autorizado a realizar com o Banco Europeu de Investimentos empréstimos e outras operações de crédito até ao montante de 80 milhões de unidades de conta europeia, integrados no quadro da ajuda excepcional a -/
theorem Spent_20324 : dateBefore 6 10 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 931/1976 art. 2 (decreto): É também autorizada a 12.ª Delegação da Direcção-Geral da Contabilidade Pública a mandar satisfazer, em conta das dotações inscritas em "Despesa extraordinária», no capítulo 18.º, artigo 365.º "Outras despesas correntes» -/
theorem Spent_20325 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings