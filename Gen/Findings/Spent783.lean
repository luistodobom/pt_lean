import PtLaw.Basic
import Gen.Acts.S783
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Resolução da Assembleia Legislativa da Região Autónoma da Madeira 8/2009/M art. 3 (decreto): A presente suspensão vigora até 31 de Dezembro de 2010. -/
theorem Spent_21901 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 668/2009 art. 1 (decreto): O artigo 1.º da Portaria n.º 1016-A/2008, de 8 de Setembro, alterada pela Portaria n.º 1551/2008, de 31 de Dezembro, passa a ter a seguinte redacção: "Artigo 1.º [...] 1 - ... 2 - ... 3 - ... 4 - ... 5 - O disposto nos n -/
theorem Spent_21902 : dateBefore 1 7 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 743/2009 art. 3 (anexo2): Sem prejuízo do disposto no n.º 2 do artigo 11.º e no n.º 2 do artigo 12.º da Portaria n.º 1144/2008, de 10 de Outubro, para as campanhas posteriores, para a campanha de 2009-2010: 1 - A recepção de candidaturas decorre  -/
theorem Spent_21903 : dateBefore 15 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 745/2009 art. 23 (anexo): As despesas efectuadas após 1 de Janeiro de 2009 são consideradas elegíveis quando os candidatos apresentem os pedidos de apoio a concursos cujos avisos de abertura sejam publicados no ano de 2009 e as respectivas operaç -/
theorem Spent_21904 : dateBefore 31 12 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings