import PtLaw.Basic
import Gen.Acts.S212
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 49368/1969 art. 39 (decreto): 1. Salvo durante um período de adaptação, que não poderá exceder três anos, a contar de 1 de Janeiro de 1970, os programas, os orçamentos anuais e a contabilidade dos CTT serão organizados em conformidade com os objectiv -/
theorem Spent_19785 : dateBefore 1 1 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 49372/1969 art. 3 (decreto): Os encargos a que der lugar a execução do presente diploma serão reembolsados ao Estado trimestralmente pela receita prevista no artigo 152.º do Decreto-Lei n.º 45698, de 30 de Abril de 1964, mediante competente guia pas -/
theorem Spent_19786 : dateBefore 11 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49374/1969 art. 7 (decreto): 1. É tornado extensivo ao ultramar o artigo 105.º do Estatuto Judiciário, aprovado pelo Decreto-Lei n.º 44278, de 14 de Abril de 1962, para começar a ter execução no ano de 1970 na província de Timor e no ano de 1971 nas -/
theorem Spent_19787 : dateBefore 31 12 1971 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49391/1969 art. único (decreto): Os motores térmicos fixos até 15 cv., exclusive, e os motores térmicos amovíveis ou locomóveis de qualquer potência são dispensados da licença e vistoria de instalação e exame de funcionamento a que se referem os artigos -/
theorem Spent_19788 : dateBefore 19 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings