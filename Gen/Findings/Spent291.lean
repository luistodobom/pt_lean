import PtLaw.Basic
import Gen.Acts.S291
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 298/1975 art. 3 (decreto): 1. É fixado em 100000$00 o valor previsto no artigo 23.º do Estatuto dos Tribunais do Trabalho, aprovado pelo Decreto-Lei n.º 41745, de 21 de Julho de 1958, actualizado pelo artigo 1.º do Decreto-Lei n.º 45699, de 30 de  -/
theorem Spent_20200 : dateBefore 30 4 1964 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 324/1975 art. 1 (decreto): É autorizado o Laboratório Nacional de Engenharia Civil a celebrar contrato para a impressão de memórias, manuais e fichas de divulgação, durante os anos de 1975-1976, até à importância de 1500000$00. -/
theorem Spent_20201 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 324/1975 art. 2 (decreto): Em 1975 - até 800000$00; Em 1976 - 700000$00. A importância fixada para o último ano será acrescida do saldo apurado no ano que lhe antecede. Vasco dos Santos Gonçalves - Mário Luís da Silva Murteira - José Joaquim Frago -/
theorem Spent_20202 : dateBefore 18 6 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings