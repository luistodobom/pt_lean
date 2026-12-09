import PtLaw.Basic
import Gen.Acts.S276
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 8/1974 art. 1 (decreto): Com vista à transferência progressiva dos poderes que o Estado Português detém sobre o território de Moçambique, são pela presente lei criados, para funcionarem no Estado de Moçambique até 25 de Junho de 1975, como estru -/
theorem Spent_20111 : dateBefore 25 6 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 433/1974 art. único (decreto): As peças de bombas automáticas mencionadas no artigo 1.º do Decreto-Lei n.º 46362, de 31 de Maio de 1965, alterado pelo Decreto-Lei n.º 48441, de 21 de Junho de 1968, importadas até 31 de Dezembro de 1973 e cujos direito -/
theorem Spent_20112 : dateBefore 2 9 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 436/1974 art. único (decreto): 1. É mantida a validade da lista dos candidatos aprovados no último concurso para tesoureiros da Fazenda Pública de 2.ª classe, publicada no Diário do Governo, 2.ª série, n.º 288, de 14 de Dezembro de 1970, até que sejam -/
theorem Spent_20113 : dateBefore 5 9 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings