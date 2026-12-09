import PtLaw.Basic
import Gen.Acts.S524
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 324/1989 art. 1 (decreto): Os pedidos de benefícios fiscais aduaneiros respeitantes a mercadorias importadas através de bilhetes de despacho numerados até 31 de Dezembro de 1982 e que ainda se encontrem por decidir podem ser declarados deferidos p -/
theorem Spent_20957 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 324/1989 art. 4 (decreto): O Ministro das Finanças pode, por despacho, declarar como deferidos os pedidos do benefício previsto no Decreto-Lei n.º 267/79, de 2 de Agosto, com dispensa de intervenção da comissão interministerial, fixando o coeficie -/
theorem Spent_20958 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 324/1989 art. 5 (decreto): Os pedidos apresentados ao abrigo da legislação aduaneira relativos a benefícios fiscais aplicáveis às empresas concessionárias de rádio e televisão, bem como às abrangidas pela previsão da Lei n.º 2073, de 23 de Dezembr -/
theorem Spent_20959 : dateBefore 1 1 1984 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings