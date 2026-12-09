import PtLaw.Basic
import Gen.Acts.S020
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 134/2002 art. 13 (decreto): 1 - As exigências de informação ao consumidor previstas no Regulamento (CE) n.º 2065/2001, da Comissão, de 22 de Outubro, e no presente diploma não se aplicam aos produtos que, comprovadamente, foram colocados no mercado -/
theorem Spent_17627 : dateBefore 1 1 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 7/2002 art. 3 (corpo): 1 - A garantia é válida até 31 de Janeiro de 2002. 2 - A data referida no número anterior poderá ser prorrogada por despacho conjunto dos Ministros das Finanças e do Equipamento Social, que determinará a extensão tempora -/
theorem Spent_17628 : dateBefore 31 1 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 214/2003 art. 12 (decreto): 1 - A partir de 1 de Agosto de 2004 é proibida a comercialização de produtos não conformes com as regras fixadas neste diploma. 2 - Os méis rotulados antes de 1 de Agosto de 2004 que estejam conformes com o Decreto-Lei n -/
theorem Spent_17629 : dateBefore 1 8 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 72-G/2003 art. 5 (decreto): 1 - A utilização e ou presença de BFDGE e NOGE no fabrico de materiais e objectos referidos no n.º 2 do artigo 2.º é permitida até 31 de Dezembro de 2004. 2 - A utilização e ou presença de BADGE no fabrico de materiais e -/
theorem Spent_17630 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 225/2003 art. 14 (decreto): É autorizada a comercialização, até ao esgotamento das existências, dos produtos que não estejam de acordo com o disposto no presente diploma, desde que tenham sido rotulados antes de 12 de Julho de 2004, de acordo com o -/
theorem Spent_17631 : dateBefore 12 7 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 230/2003 art. 11 (decreto): Os produtos fabricados antes de 12 de Julho de 2004 que não estejam de acordo com este diploma podem ser comercializados até ao esgotamento das suas existências, desde que rotulados de acordo com o Decreto-Lei n.º 81/92, -/
theorem Spent_17632 : dateBefore 12 7 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 290/2003 art. 13 (decreto): É autorizada a comercialização, até ao esgotamento das existências, dos produtos não conformes com o presente diploma, desde que tenham sido rotulados antes de 12 de Julho de 2004, de acordo com o Decreto-Lei n.º 302/85, -/
theorem Spent_17633 : dateBefore 12 7 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 72/2003 art. 30 (decreto): A autoridade competente deve verificar se os OGM que contenham genes de resistência aos antibióticos utilizados na terapêutica médica ou veterinária são considerados na avaliação dos riscos ambientais, a fim de identific -/
theorem Spent_17634 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings