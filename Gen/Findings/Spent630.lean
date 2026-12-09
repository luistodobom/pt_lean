import PtLaw.Basic
import Gen.Acts.S630
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 130/1997 art. 2 (decreto): O presente regime excepcional aplica-se até 31 de Dezembro de 1998, designadamente no que se refere ao regime previsto no artigo 4.º do Decreto-Lei n.º 243/96, de 19 de Dezembro. Aprovada em 14 de Novembro de 1997. O Pre -/
theorem Spent_21383 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 370/1997 art. 2 (decreto): 1 - Para efeitos do disposto no artigo anterior, a administração liquidatária do ex-IROMA transferirá mensalmente, durante o corrente ano e a partir da data da publicação do presente diploma, para o Centro Nacional de Pe -/
theorem Spent_21384 : dateBefore 1 1 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 373/1997 art. único (decreto): É prorrogado o prazo estabelecido no artigo 1.º do Decreto-Lei n.º 13/96, de 29 de Fevereiro, mantendo-se a vigência dos artigos 1.º e 2.º do Decreto-Lei n.º 263/90, de 30 de Agosto, até 31 de Dezembro de 1999. Visto e a -/
theorem Spent_21385 : dateBefore 31 12 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 130-B/1997 art. 2 (decreto): É aditado ao artigo 61.º da Lei n.º 52-C/96, de 27 de Dezembro, uma nova alínea com a seguinte redacção: «Artigo 61.º [...] ... a) ... b) ... c) A assumir passivos da Região Autónoma da Madeira vencidos e a vencer em 199 -/
theorem Spent_21386 : dateBefore 30 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings