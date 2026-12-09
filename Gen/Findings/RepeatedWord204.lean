import PtLaw.Basic
import Gen.Acts.S204
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48921/1969 art. 1 (decreto):  É concedido, a título transitório, a todos os os servidores civis do Estado em serviço na província da Guiné,  -/
theorem RepeatedWord_19743 : repeatedWord " É concedido, a título transitório, a todos os os servidores civis do Estado em serviço na província da Guiné, " "os" := by decide +kernel

/-- DL 48948/1969 art. 20 (decreto):  º 47413, de 23 de Dezembro de 1966. 2. O não cumprimento do que for determinado nos termos do n.º 2 do do artigo 17.º é punido, pelo Ministro das Finanças, com multa   -/
theorem RepeatedWord_19746 : repeatedWord " º 47413, de 23 de Dezembro de 1966. 2. O não cumprimento do que for determinado nos termos do n.º 2 do do artigo 17.º é punido, pelo Ministro das Finanças, com multa  " "do" := by decide +kernel

end PtLaw.Findings