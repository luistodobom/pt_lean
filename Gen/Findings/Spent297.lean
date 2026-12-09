import PtLaw.Basic
import Gen.Acts.S297
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 556/1975 art. único (decreto): É prorrogado até 31 de Dezembro de 1975 o prazo de vigência do Decreto-Lei n.º 46183, de 8 de Fevereiro de 1965, em relação aos produtos incluídos nos n.os 3 e 4 da lista a ele anexa, aplicando-se o disposto neste artigo -/
theorem Spent_20223 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 562/1975 art. 11 (decreto): Em caso de expiração do presente Acordo, as suas disposições continuarão a ser aplicadas às obrigações ainda não cumpridas e resultantes dos contratos de cooperação económica, técnica e científica concluídos durante o se -/
theorem Spent_20224 : dateBefore 14 6 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 563/1975 art. 3 (decreto): O presente diploma terá efeitos a partir da data em que os referidos agentes iniciaram aquelas funções, abrangendo ainda os que tenham desempenhado idênticas atribuições até à homologação das comissões de gestão. Visto e -/
theorem Spent_20225 : dateBefore 18 9 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 580/1975 art. 1 (decreto): É prorrogado até 31 de Dezembro de 1975 o regime estabelecido nos artigos 1.º a 3.º do Decreto-Lei n.º 472/74, de 20 de Setembro, e no artigo 1.º do Decreto-Lei n.º 813/74, de 31 de Dezembro, quanto à aquisição de casas  -/
theorem Spent_20226 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 581/1975 art. 1 (decreto): O pessoal docente que até 31 de Dezembro do ano corrente for provido nos quadros dos estabelecimentos de ensino secundário, em resultado do concurso aberto por aviso publicado no Diário do Governo, 2.ª série, n.º 127, de -/
theorem Spent_20227 : dateBefore 1 10 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 588/1975 art. 1 (decreto): Artigo 1.º - 1. Em todas as cooperativas agrícolas e suas uniões constituídas à data da entrada em vigor do Decreto-Lei n.º 390/75, de 22 de Julho, e geridas por órgãos sociais normais, serão realizadas, obrigatoriamente -/
theorem Spent_20228 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings