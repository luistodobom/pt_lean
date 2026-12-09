import PtLaw.Basic
import Gen.Acts.S382
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 16/1980 art. 13 (decreto): A comissão organizadora cessará as suas funções, após terminar as tarefas que lhe são cometidas pelo presente diploma, mediante despacho do Primeiro-Ministro, sob proposta do Ministro dos Negócios Estrangeiros. ARTIGO 2. -/
theorem Spent_20534 : dateBefore 15 4 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings