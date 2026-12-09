import PtLaw.Basic
import Gen.Acts.S644
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 23/1999 art. único (decreto): Os contratos de trabalho a termo certo do pessoal auxiliar no exercício de funções de acção educativa na administração local autárquica são prorrogados, a título excepcional, até 30 de Setembro de 1999. Visto e aprovado  -/
theorem Spent_21430 : dateBefore 30 9 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 28/1999 art. 1 (decreto): «Artigo 3.º 1 - ... 2 - ... 3 - ... 4 - ... 5 - ... 6 - ... 7 - O encerramento da liquidação da CRCB, para efeito da elaboração da conta final, deverá ser efectuado até 31 de Dezembro de 1998. 8 - (Anterior n.º 7.) 9 - ( -/
theorem Spent_21431 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43/1999 art. 3 (decreto): O relatório e a conta final de gerência do Secretariado relativos ao exercício do ano de 1998 deverão ser apresentados pelo Instituto Português da Juventude até 30 dias após o respectivo termo, acompanhados dos documento -/
theorem Spent_21432 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 7/1999 art. 102 (anexo2): 1 - São proibidas quaisquer medidas não baseadas em considerações de ordem prudencial que possibilitem o acesso privilegiado às instituições financeiras por parte das instituições ou organismos da Comunidade, dos governo -/
theorem Spent_21433 : dateBefore 1 1 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 7/1999 art. 222 (anexo2): O Tribunal de Justiça é assistido por oito advogados-gerais. Contudo, a partir de 1 de Janeiro de 1995, será nomeado um 9.º advogado-geral até 6 de Outubro de 2000. Ao advogado-geral cabe apresentar publicamente, com tod -/
theorem Spent_21434 : dateBefore 6 10 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings