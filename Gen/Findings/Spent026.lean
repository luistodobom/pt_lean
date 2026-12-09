import PtLaw.Basic
import Gen.Acts.S026
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 216/2008 art. 18 (decreto): É permitida a comercialização de produtos não conformes com o presente decreto-lei até 31 de Dezembro de 2009, desde que estejam em conformidade com o Decreto-Lei n.º 212/2000, de 2 de Setembro. -/
theorem Spent_17656 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 34/2008 art. 20 (decreto): 1 - As Portarias n.os 42/2004, de 14 de Janeiro, e 1178-B/2000, de 15 de Dezembro, são revistas até 15 de Setembro de 2008, tendo em consideração o disposto no n.º 6 do artigo 32.º do Regulamento das Custas Processuais.  -/
theorem Spent_17657 : dateBefore 15 9 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 34/2008 art. 21 (decreto): 1 - Para execução do presente decreto-lei, o Ministério da Justiça obriga-se a proceder às alterações que se afigurem necessárias para a adaptação do sistema informático das custas processuais ao respectivo Regulamento.  -/
theorem Spent_17658 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 20/2008 art. 7 (corpo): 1 - É repristinado, a partir de 1 de Maio de 2007, o artigo 51.º do Decreto-Lei n.º 87/2001, de 17 de Março. 2 - O disposto no número anterior produz efeitos até à data da entrada em vigor do diploma que proceda à revisã -/
theorem Spent_17659 : dateBefore 1 5 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 147/2008 art. 31 (decreto): A autoridade competente elabora e apresenta à Comissão Europeia, até 30 de Abril de 2013, um relatório sobre a experiência obtida com a aplicação do presente decreto-lei que deve incluir os dados e informações constantes -/
theorem Spent_17660 : dateBefore 30 4 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 116/2008 art. 27 (decreto): O disposto na presente subsecção vigora até ao dia 31 de Dezembro de 2008, enquanto não entrar em vigor o n.º 2 do artigo 6.º-A do Decreto-Lei n.º 519-F2/79, de 29 de Dezembro, aditado pelo artigo 18.º deste decreto-lei, -/
theorem Spent_17661 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 116/2008 art. 33 (decreto): 1 - O regime da obrigatoriedade do registo previsto no artigo 8.º-A, aditado pelo artigo 2.º deste diploma ao Código do Registo Predial, apenas se aplica aos factos, acções e outros actos sujeitos a registo predial obrig -/
theorem Spent_17662 : dateBefore 2 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 211-A/2008 art. 12 (corpo): 1 - Até 31 de Dezembro de 2011, o limite de garantia previsto no n.º 1 do artigo 166.º do Regime Geral das Instituições de Crédito e Sociedades Financeiras e na portaria n.º 1340/98 (2.ª série), de 12 de Dezembro, passa  -/
theorem Spent_17663 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings