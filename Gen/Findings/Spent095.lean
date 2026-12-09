import PtLaw.Basic
import Gen.Acts.S095
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43456/1960 art. 2 (decreto): Seja qual for o valor das obras a realizar, não poderá a Direcção-Geral dos Edifícios e Monumentos Nacionais despender com pagamentos relativos às obras executadas, por virtude de contrato, mais de 640000$00 no corrente  -/
theorem Spent_18622 : dateBefore 31 12 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 18187/1961 art. 3 (decreto): As disposições da presente portaria são também aplicáveis aos armazéns ou depósitos que forem instalados fora da cidade, vilas e áreas urbanizadas ou de turismo. Consideram-se, porém, respeitadas as condições sanitárias  -/
theorem Spent_18623 : dateBefore 30 10 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43471/1961 art. 1 (decreto): É prorrogado até 31 de Dezembro de 1961 o prazo para a conclusão dos trabalhos a cargo da delegação da Direcção-Geral dos Serviços de Urbanização na cidade da Horta, compreendidos na alínea b) do plano a que se referem o -/
theorem Spent_18624 : dateBefore 31 12 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 43474/1961 art. 1 (decreto): O Fundo de Socorro Social reger-se-á, durante o ano de 1961, pelo regime estabelecido no Decreto-Lei n.º 42093, de 9 de Janeiro de 1959, com as alterações introduzidas pelos Decretos-Leis n.os 42299, 42818 e 43144, respe -/
theorem Spent_18625 : dateBefore 31 12 1961 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings