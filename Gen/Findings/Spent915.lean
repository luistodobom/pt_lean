import PtLaw.Basic
import Gen.Acts.S915
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 27-A/2019 art. 18 (decreto): Os cidadãos nacionais do Reino Unido e seus familiares devem proceder à troca dos seus títulos de condução até 31 de dezembro de 2020, em derrogação do prazo previsto no n.º 4 do artigo 125.º do Código da Estrada, aprova -/
theorem Spent_22447 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 117-A/2019 art. 3 (decreto): A presente requisição civil produz efeitos até ao dia 15 de maio de 2019. -/
theorem Spent_22448 : dateBefore 15 5 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 53/2019 art. 11 (decreto): Os titulares dos depósitos existentes nos terminais marítimos e dos depósitos que funcionem como portos secos e os operadores de transporte no hinterland devem, até 31 de dezembro de 2019, adaptar os seus sistemas eletró -/
theorem Spent_22449 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings