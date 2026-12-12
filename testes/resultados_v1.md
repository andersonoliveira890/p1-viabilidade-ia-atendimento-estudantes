# Resultados — prompt v1

Modelo: `qwen3.5:4b-q4_K_M` · temperatura 0 · thinking desligado · rodado em 12/12/2026 12:50

## Exemplo 1

**Mensagem:** Boa noite! Desde ontem não consigo entrar no ambiente virtual, aparece "usuário ou senha inválidos" mesmo depois de redefinir a senha. Tenho atividade para entregar sexta.

```json
{"categoria_principal": "acesso_plataforma", "categoria_secundaria": null, "confianca": "alta", "justificativa": "O estudante relata erro de login e dificuldade de acesso ao ambiente virtual."}
```

## Exemplo 2

**Mensagem:** oi, o boleto de dezembro veio com valor errado, maior q o normal. aproveitando, preciso de uma declaração de matrícula pro estágio, como faço?

```json
{
  "categoria_principal": "financeiro",
  "categoria_secundaria": "documentos",
  "confianca": "alta",
  "justificativa": "O estudante relata um erro no valor do boleto e solicita uma declaração de matrícula."
}
```

## Exemplo 3

**Mensagem:** Tirei 4,5 na prova de Estatística e tenho certeza que a questão 3 foi corrigida errado, minha resposta está igual ao gabarito. Se eu reprovar perco a bolsa. Peço que revisem minha nota com urgência.

```json
{
  "categoria_principal": "revisao_nota",
  "categoria_secundaria": "conteudo_avaliacoes",
  "confianca": "alta",
  "justificativa": "O estudante solicita explicitamente a revisão de uma nota contestada, citando erro na correção e impacto financeiro."
}
```


## Análise

| # | Esperado | Obtido | Avaliação |
|---|---|---|---|
| 1 | `acesso_plataforma` / `null` / alta | `acesso_plataforma` / `null` / alta | Correto. Não confundiu o prazo citado com um pedido sobre calendário. |
| 2 | `financeiro` / `documentos` | `financeiro` / `documentos` / alta | Correto. Identificou os dois assuntos mesmo com escrita informal ("q", "pro"). |
| 3 | `revisao_nota` / `financeiro` ou `null` | `revisao_nota` / `conteudo_avaliacoes` / alta | Principal correta e sem opinar sobre a nota. A secundária é discutível: o prompt diz que `conteudo_avaliacoes` exclui pedidos de revisão, e a menção à bolsa (risco financeiro) não apareceu. |

**Observações:**

- O formato variou: o exemplo 1 veio em uma linha e os outros em várias. Os três são JSON válido, mas a variação mostra que o formato não está totalmente sob controle.
- O modelo deu confiança "alta" nos três casos. Com só 3 exemplos claros, não dá para saber se ele sabe indicar incerteza; isso precisa de casos vagos na semana 2.
- A urgência do exemplo 3 ("perco a bolsa", "com urgência") não aparece em nenhum campo, porque o v1 não pede prioridade. Isso reforça que prioridade é outra funcionalidade (seção 3) e não deve ficar escondida na classificação.
- Ideias para o v2 (semana 2), uma mudança por vez: deixar mais clara a diferença entre `conteudo_avaliacoes` e `revisao_nota`; incluir exemplos no prompt (few-shot); testar mensagens vagas e com tentativa de manipulação.