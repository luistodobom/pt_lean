import PtLaw.Basic
import Gen.Acts.S713
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 31-A/2004 art. 65 (decreto): Os direitos aduaneiros aplicáveis à importação na Comunidade de produtos industriais originários do Chile incluídos nas categorias "Year 0» e "Year 3» do Anexo I (calendário de desmantelamento pautal da Comunidade) serão -/
theorem Spent_21676 : dateBefore 1 1 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 31-A/2004 art. 66 (decreto): Os direitos aduaneiros aplicáveis à importação no Chile de produtos originários da Comunidade incluídos nas categorias "Year 0», "Year 5» e "Year 7» do Anexo II (calendário de desmantelamento pautal do Chile) serão elimi -/
theorem Spent_21677 : dateBefore 1 1 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 360/2004 art. 14 (decreto): 1 - ... a) ... i) 0,50 ha de fruticultura (pomóideas, prunóideas, citrinos - incluindo limoeiros) estreme ou vinha estreme ou olival estreme; ii) ... iii) ... b) ... c) ... d) ... e) ... 2 - ... 3 - ... 4 - ... 5 - ... 6 -/
theorem Spent_21678 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 360/2004 art. 63 (decreto): 1 - Para efeitos de atribuição das ajudas e para toda a área objecto da mesma, os beneficiários devem comprometer-se, durante o período de concessão, a: a) ... b) ... c) ... d) ... e) ... f) ... g) ... 2 - Excepcionalmen -/
theorem Spent_21679 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 7/2004 art. 36 (decreto): O presente Protocolo estará aberto à assinatura dos Estados e das organizações regionais de integração económica nos escritórios das Nações Unidas, em Nairobi, de 15 a 26 de Maio de 2000 e na sede das Nações Unidas, em N -/
theorem Spent_21680 : dateBefore 4 6 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings