import PtLaw.Basic
import Gen.Acts.S563
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 251/1992 art. 139 (decreto): Enquanto não forem submetidas ao regime cinegético geral ou especial, ou até 1 de Junho de 1993, o exercício de caça nas áreas definidas como zonas de caça condicionada, ao abrigo do disposto nos artigos 122.º e 127.º do -/
theorem Spent_21109 : dateBefore 1 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 251/1992 art. 140 (decreto): 1 - Até à sua integração em zonas de regime cinegético especial ou até à sua integração expressa no regime cinegético geral, por despacho do director-geral das Florestas, é proibido o exercício da caça nas áreas que fora -/
theorem Spent_21110 : dateBefore 1 6 1993 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 254/1992 art. 19 (decreto): 2 - Os diplomas regulamentares publicados em execução do Decreto-Lei n.º 154/85, de 9 de Maio, mantêm-se em vigor até à sua substituição pelos diplomas a publicar em execução do presente decreto-lei. Visto e aprovado em  -/
theorem Spent_21111 : dateBefore 10 11 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 257/1992 art. 1 (decreto): 2 - A contribuição a que se refere o número anterior será feita através de notas promissórias resgatáveis até 31 de Agosto de 1997. -/
theorem Spent_21112 : dateBefore 31 8 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings