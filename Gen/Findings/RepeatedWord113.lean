import PtLaw.Basic
import Gen.Acts.S113
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44309/1962 art. 22 (decreto):  » refere-se aos casos em que o trabalhador, devendo prestar os serviços ajustados em local distante do do seu recrutamento, tem de deslocar-se e mudar a sua residênci  -/
theorem RepeatedWord_18810 : repeatedWord " » refere-se aos casos em que o trabalhador, devendo prestar os serviços ajustados em local distante do do seu recrutamento, tem de deslocar-se e mudar a sua residênci " "do" := by decide +kernel

/-- Decreto 44309/1962 art. 122 (decreto):  , por virtude de contratos de trabalho, hajam de prestar os serviços ajustados em província diversa da da sua origem têm direito a um subsídio de embarque igual a mei  -/
theorem RepeatedWord_18811 : repeatedWord " , por virtude de contratos de trabalho, hajam de prestar os serviços ajustados em província diversa da da sua origem têm direito a um subsídio de embarque igual a mei " "da" := by decide +kernel

end PtLaw.Findings