import PtLaw.Basic
import Gen.Acts.S674
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 70/2001 art. 8 (decreto): A assembleia geral da GAIAPOLIS deverá reunir na sua sede social até ao 30.º dia útil após a publicação do presente diploma para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros de 25 -/
theorem Spent_21541 : dateBefore 15 2 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 27/2001 art. 54 (decreto): Constituem excepção aos indicadores urbanísticos definidos nos artigos 32.º, 33.º, 35.º a 38.º e 40.º a 51.º a legalização de edificações existentes à data de entrada em vigor do PU e desde que construídas até 31 de Deze -/
theorem Spent_21542 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 77/2001 art. 27 (decreto): A assunção de encargos durante o ano de 2001, nos termos do artigo 79.º da Lei n.º 30-C/2000, de 29 de Dezembro, depende de autorização do Ministro da Defesa Nacional. -/
theorem Spent_21543 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 77/2001 art. 30 (decreto): 1 - As reposições efectuadas nos serviços e organismos integrados ou que venham a integrar-se no novo regime a que se refere o n.º 1 do artigo 2.º do presente diploma regem-se pelo disposto no artigo 6.º do Decreto-Lei n -/
theorem Spent_21544 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 77/2001 art. 48 (decreto): É prorrogado, a título excepcional, até 31 de Dezembro de 2001 o prazo previsto nos artigos 1.º e 5.º do Decreto-lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decr -/
theorem Spent_21545 : dateBefore 31 12 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 83/2001 art. 28 (decreto): É revogado o Decreto-Lei n.º 250/91, de 16 de Julho, mantendo-se em vigor o actual quadro de pessoal da Secretaria-Geral até à entrada em vigor da portaria prevista no artigo 19.º, sem prejuízo do disposto no n.º 2 do ar -/
theorem Spent_21546 : dateBefore 1 3 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings