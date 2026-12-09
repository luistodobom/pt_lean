import PtLaw.Basic
import Gen.Acts.S556
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 10/1992 art. 75 (anexo):  adas de liberdade por motivos relacionados com o conflito armado serão mantidas em locais separados dos dos homens. Serão colocadas sob vigilância directa de mulheres.   -/
theorem RepeatedWord_21082 : repeatedWord " adas de liberdade por motivos relacionados com o conflito armado serão mantidas em locais separados dos dos homens. Serão colocadas sob vigilância directa de mulheres.  " "dos" := by decide +kernel

/-- RAR 10/1992 art. 77 (anexo):  ou internadas por razões ligadas ao conflito armado, as crianças serão mantidas em locais separados dos dos adultos, salvo nos casos de famílias alojadas como unidades   -/
theorem RepeatedWord_21083 : repeatedWord " ou internadas por razões ligadas ao conflito armado, as crianças serão mantidas em locais separados dos dos adultos, salvo nos casos de famílias alojadas como unidades  " "dos" := by decide +kernel

/-- RAR 10/1992 art. 5 (anexo3):  de uma mesma família partilharem o mesmo alojamento, as mulheres serão mantidas em locais separados dos dos homens e serão colocadas sob a vigilância imediata de mulher  -/
theorem RepeatedWord_21084 : repeatedWord " de uma mesma família partilharem o mesmo alojamento, as mulheres serão mantidas em locais separados dos dos homens e serão colocadas sob a vigilância imediata de mulher " "dos" := by decide +kernel

end PtLaw.Findings