import PtLaw.Basic
import Gen.Acts.S582
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 90/1994 art. 2 (decreto): Os actuais membros dos conselhos directivo, executivo e consultivo da FLAD mantêm-se em funções até ao termo dos presentes mandatos, devendo as futuras designações cumprir a disciplina estabelecida pelas novas redacções  -/
theorem Spent_21182 : dateBefore 18 3 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings