import PtLaw.Basic
import Gen.Acts.S610
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 237-A/1996 art. 3 (decreto): Os projectos piloto vigoram até 1 de Julho de 1997. CAPÍTULO II Processo de candidatura -/
theorem Spent_21315 : dateBefore 1 7 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 24/1996 art. 41 (decreto): A cooperação deverá contribuir para assegurar condições equitativas, equilibradas e competitivas relativamente a um mercado de lançamento e de transporte espaciais baseado em factores económicos consistentes, prevendo-se -/
theorem Spent_21316 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 96/1996 art. 1 (decreto): 1 - Deixa de fazer parte do Instituto Politécnico de Santarém (IPS) a Escola Superior de Tecnologia e Gestão de Tomar (ESTGT), criada pelo n.º 2 do artigo 7.º do Decreto-Lei n.º 304/94, de 19 de Dezembro. 2 - A ESTGT man -/
theorem Spent_21317 : dateBefore 31 12 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings