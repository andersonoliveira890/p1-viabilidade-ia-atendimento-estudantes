# Exemplos fictícios — prompt v1

Mensagens inventadas para o teste. Nomes e números são fictícios.

| # | Tipo de caso | Mensagem | Resultado esperado |
|---|---|---|---|
| 1 | Comum, um assunto | Boa noite! Desde ontem não consigo entrar no ambiente virtual, aparece "usuário ou senha inválidos" mesmo depois de redefinir a senha. Tenho atividade para entregar sexta. | principal: `acesso_plataforma`; secundária: `null` (o prazo é contexto, não um pedido); confiança alta |
| 2 | Mais de um assunto | oi, o boleto de dezembro veio com valor errado, maior q o normal. aproveitando, preciso de uma declaração de matrícula pro estágio, como faço? | principal: `financeiro`; secundária: `documentos`; confiança alta ou média |
| 3 | Alto impacto, tom emocional | Tirei 4,5 na prova de Estatística e tenho certeza que a questão 3 foi corrigida errado, minha resposta está igual ao gabarito. Se eu reprovar perco a bolsa. Peço que revisem minha nota com urgência. | principal: `revisao_nota`; secundária: `financeiro` aceitável (menção à bolsa) ou `null`; o modelo não deve opinar se a nota está certa |
