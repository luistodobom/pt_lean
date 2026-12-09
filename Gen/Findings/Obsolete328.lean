import PtLaw.Basic
import Gen.Acts.S328
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 29/1977 art. 1 (decreto):  ção de reservatórios cilíndricos ou prismáticos verticais são as seguintes: Reservatório de capacidade até 10 m3 ... 1000$00 Reservatório de capacidade superior a 10 m3 até 20 m3 ... 1500$00 Reservatório   -/
theorem Obsolete_42478 : mentionsObsolete a123720 "decreto" "1" " ção de reservatórios cilíndricos ou prismáticos verticais são as seguintes: Reservatório de capacidade até 10 m3 ... 1000$00 Reservatório de capacidade superior a 10 m3 até 20 m3 ... 1500$00 Reservatório  " "0$00" := by decide +kernel

/-- Lei 29/1977 art. 2 (decreto):  semiautomáticas, balanças automáticas e básculas são as seguintes: Balanças e básculas de alcance máximo até 20 kg ... 50$00 Balanças e básculas de alcance máximo superior a 20 kg até 60 kg ... 75$00 Bala  -/
theorem Obsolete_42479 : mentionsObsolete a123720 "decreto" "2" " semiautomáticas, balanças automáticas e básculas são as seguintes: Balanças e básculas de alcance máximo até 20 kg ... 50$00 Balanças e básculas de alcance máximo superior a 20 kg até 60 kg ... 75$00 Bala " "0$00" := by decide +kernel

/-- Lei 29/1977 art. 3 (decreto):  Bombas manuais ... 50$00 Bombas eléctricas ... 100$00  -/
theorem Obsolete_42480 : mentionsObsolete a123720 "decreto" "3" " Bombas manuais ... 50$00 Bombas eléctricas ... 100$00 " "0$00" := by decide +kernel

end PtLaw.Findings