import PtLaw.Basic
import Gen.Acts.S277
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 450/1974 art. 4 (decreto): 1. Até 31 de Dezembro de 1974, ouvido o conselho de administração, será aprovada por decreto-lei a lei orgânica do Banco de Angola. 2. Até à entrada em vigor da lei referida no número anterior, o Banco de Angola continua -/
theorem Spent_20114 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 450/1974 art. 8 (decreto): 1. Até 30 de Novembro de 1974 serão elaborados e submetidos ao Ministro das Finanças o balanço e contas em relação ao período do exercício em curso, que terminará em 14 de Setembro de 1974. 2. Com a aprovação do balanço  -/
theorem Spent_20115 : dateBefore 30 11 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 451/1974 art. 4 (decreto): 1. Até 31 de Dezembro de 1974, ouvido o conselho de administração, será aprovado por decreto-lei a lei orgânica do Banco Nacional Ultramarino. 2. Até à entrada em vigor da lei referida no número anterior, o Banco Naciona -/
theorem Spent_20116 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 451/1974 art. 8 (decreto): 1. Até 30 de Novembro de 1974 serão elaborados e submetidos ao Ministro das Finanças o balanço e contas em relação ao período do exercício em curso, que terminará em 14 de Setembro de 1974. 2. Com a aprovação do balanço  -/
theorem Spent_20117 : dateBefore 30 11 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 452/1974 art. 4 (decreto): 1. Até 31 de Dezembro de 1974, ouvido o conselho de administração, será aprovada por decreto-lei a lei orgânica do Banco de Portugal. 2. Até à entrada em vigor da lei referida no número anterior, o Banco de Portugal cont -/
theorem Spent_20118 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 452/1974 art. 8 (decreto): 1. Até 30 de Novembro de 1974, serão elaborados e submetidos ao Ministro das Finanças o balanço e contas em relação ao período do exercício em curso, que terminará em 14 de Setembro de 1974. 2. Com a aprovação do balanço -/
theorem Spent_20119 : dateBefore 30 11 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 458/1974 art. 2 (decreto): 1. O pessoal da Junta Nacional de Fomento das Pescas que constar de despacho do Secretário de Estado das Pescas, publicado nos termos do disposto no n.º 4 do artigo 4.º do Decreto-Lei n.º 240/74, de 5 de Junho, fica inte -/
theorem Spent_20120 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 590/1974 art. 2 (decreto): 2. Os aumentos estabelecidos para as actuais remunerações iguais ou superiores a 7500$00 mensais consideram-se suspensos, nos termos do n.º 1 do artigo 4.º do Decreto-Lei n.º 217/74, de 27 de Maio, e artigo 1.º do Decret -/
theorem Spent_20121 : dateBefore 4 9 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 480/1974 art. 2 (decreto): Os certificados de aforro referidos no artigo anterior serão emitidos pela Junta do Crédito Público a favor dos beneficiários e terão as características dos certificados de aforro emitidos nos termos do Decreto-Lei n.º 4 -/
theorem Spent_20122 : dateBefore 30 12 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings