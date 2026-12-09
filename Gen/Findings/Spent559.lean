import PtLaw.Basic
import Gen.Acts.S559
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 112/1992 art. 1 (decreto): As empresas obrigadas por lei à consolidação de contas nos termos do Decreto-Lei n.º 238/91, de 2 de Julho, e das disposições aplicáveis do Código das Sociedades Comerciais, poderão apresentar e apreciar, até 30 de Junho -/
theorem Spent_21098 : dateBefore 30 6 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 17-A/1992 art. 2 (anexo): Um lote de 135000 acções, correspondente a 9% do capital social, destina-se à aquisição pelas empresas que lideram os tratados de resseguro de seguros de crédito e de seguros de caução da COSEC, em vigor durante o ano de -/
theorem Spent_21099 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 17-A/1992 art. 3 (anexo): Um lote de 165000 acções, correspondente a 11% do capital social, destina-se à aquisição por seguradoras de crédito ou caução que no ano de 1992, sejam resseguradoras ou resseguradas da COSEC, com excepção das empresas c -/
theorem Spent_21100 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 29/1992 art. 67 (decreto): 1 - a) O presente Tratado é assinado em uma única via original nas línguas francesa e inglesa, tendo os textos igual valor. b) Textos oficiais serão determinados pelo diretor-geral depois de consultados os governos inter -/
theorem Spent_21101 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 13/1992 art. 11 (decreto): No ano de 1992, a título excepcional, as candidaturas previstas no n.º 4 do artigo 1.º podem ser apresentadas durante o mês de Outubro. Presidência do Conselho de Ministros, 11 de Maio de 1992. Joaquim Fernando Nogueira  -/
theorem Spent_21102 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings