import PtLaw.Basic
import Gen.Acts.S346
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 34/1978 art. 1 (decreto): É concedida autorização ao Governo para contrair, em nome da República Portuguesa e durante o ano de 1978, empréstimos externos no mercado financeiro internacional até ao limite do contravalor em escudos de 500 milhões d -/
theorem Spent_20407 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings