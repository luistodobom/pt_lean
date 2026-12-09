import PtLaw.Basic
import Gen.Acts.S385
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 283/1980 art. 8 (decreto): 2 - Até 31 de Dezembro de 1980, o orçamento da Inspecção do Trabalho continuará a suportar os encargos que eram cometidos a estes serviços no âmbito da Região Autónoma da Madeira. -/
theorem Spent_20540 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 284/1980 art. 12 (decreto): 2 - Até 31 de Dezembro de 1980, o orçamento do Gabinete de Gestão do Fundo de Desemprego continuará a suportar os encargos que eram cometidos ao Fundo de Desemprego no âmbito da Região Autónoma da Madeira. -/
theorem Spent_20541 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 294/1980 art. 8 (decreto): Até que sejam publicados os diplomas referidos no presente decreto-lei, a ANA, E. P., e o Governo da República manterão todas as atribuições, competências e poderes previstos no Decreto-Lei n.º 246/79, de 25 de Julho, e  -/
theorem Spent_20542 : dateBefore 1 8 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRg 15/1980/A art. 10 (decreto): Os critérios definidos no presente diploma serão tomados em consideração pelo Governo Regional nos apoios financeiros a prestar durante o corrente ano. Aprovado pela Assembleia Regional dos Açores em 25 de Junho de 1980. -/
theorem Spent_20543 : dateBefore 21 7 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings