import PtLaw.Basic
import Gen.Acts.S290
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 263/1975 art. 3 (decreto): Ficarão unicamente excluídas do imposto extraordinário as pessoas, singulares ou colectivas, declaradas expressamente isentas deste imposto e aquelas cuja contribuição industrial liquidada para cobrança no ano de 1975, o -/
theorem Spent_20196 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 269/1975 art. 4 (decreto): No ano de 1975 é fixado em 30 de Junho o termo do prazo referido no artigo 9.º do Regulamento para pagamento do imposto respeitante a motociclos, aeronaves e barcos de recreio, o qual é devido por inteiro, nos termos do  -/
theorem Spent_20197 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 268/1975 art. 4 (decreto): A fim de satisfazer encargos respeitantes a anos económicos anteriores, fica a 1.ª Delegação da Direcção-Geral da Contabilidade Pública autorizada a ordenar pagamentos até ao montante de 8921461$10, em conta da verba do  -/
theorem Spent_20198 : dateBefore 22 5 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 338-A/1975 art. 158-A (decreto): a) ... 1) ... 2) ... b) ... 1) Três anos de tempo de permanência no posto de tenente; 2) Ter desempenhado, pelo menos durante dois dos três anos exigidos na subalínea anterior, serviço efectivo em unidades aéreas ou unid -/
theorem Spent_20199 : dateBefore 22 5 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings