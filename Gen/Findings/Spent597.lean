import PtLaw.Basic
import Gen.Acts.S597
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 101/1995 art. 237-A (decreto): Até final do ano de 1997 não são aplicáveis à adjudicação de obras públicas pelos serviços de produção, de distribuição e de transporte de águas as disposições do presente diploma relativas à obrigatoriedade de publicaçã -/
theorem Spent_21267 : dateBefore 31 12 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 15/1995 art. 11 (decreto): O presente Protocolo Adicional entra em vigor quando ratificado e manter-se-á vigente até seis meses depois da data em que qualquer das Partes Contratantes notifique a outra Parte do seu desejo de o denunciar. Feito na P -/
theorem Spent_21268 : dateBefore 25 8 1994 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 49-A/1995 art. 32 (decreto): 1 - Se até 31 de Julho de 1995 a SGPS prevista no artigo 30.º não realizar a compra ou não efectuar o depósito referidos no n.º 1 do artigo anterior, reverterão automaticamente para o Estado, sem direito a qualquer indem -/
theorem Spent_21269 : dateBefore 31 7 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 118/1995 art. 2 (decreto): Fica o Ministério do Ambiente e Recursos Naturais excepcionalmente autorizado a proceder, até 31 de Dezembro de 1995, ao ajuste directo dos contratos referidos no artigo anterior cuja estimativa de custo global por contr -/
theorem Spent_21270 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 17/1995 art. único (decreto): O prazo previsto para o regime transitório definido no artigo 24.º do Regulamento do Exercício da Actividade Industrial, aprovado pelo Decreto Regulamentar n.º 25/93, de 17 de Agosto, é prorrogado até 31 de Dezembro de 1 -/
theorem Spent_21271 : dateBefore 31 12 1995 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings