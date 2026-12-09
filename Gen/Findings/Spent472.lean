import PtLaw.Basic
import Gen.Acts.S472
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 1/1986 art. 4 (decreto): 1 - O regime do presente diploma aplica-se aos contratos cujo objecto se inclua no âmbito definido pelo artigo 1.º que não tenham já caducado ou sido revogados. 2 - Os contratos referidos no número anterior serão regista -/
theorem Spent_20828 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 1/1986/M art. 1 (decreto): a) Até 31 de Dezembro de 1986 e até 31 de Dezembro de 1989, os contemplados na alínea a) do artigo 1.º, respectivamente; b) Até 31 de Dezembro de 1991, o contemplado na alínea b) do artigo 1.º -/
theorem Spent_20829 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 1/1986/M art. 3 (decreto): 1 - Os docentes que, tendo adquirido direito a colocação, não possam apresentar-se para assinar ou renovar, nos prazos legalmente estabelecidos, o correspondente contrato e consequente início de funções poderão, por moti -/
theorem Spent_20830 : dateBefore 27 9 1945 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 20-D/1986 art. 2 (decreto): 1 - Aos contribuintes que, no prazo a que se refere o n.º 6 do artigo anterior, procedam ao pagamento total ou parcial das suas contribuições e quotizações em dívida não será exigível o pagamento dos juros de mora vencid -/
theorem Spent_20831 : dateBefore 31 12 1985 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings