# P1 — Análise de viabilidade de IA no atendimento a estudantes

Projeto do bloco P1 da capacitação TrendsIA (Instituto Hardware Br), com o tema "Análise de viabilidade para um caso real".

## Caso

Uma instituição de ensino digital recebe milhares de mensagens de estudantes. A proposta é usar IA para:

1. classificar as mensagens por assunto;
2. definir a prioridade;
3. encaminhar ao setor responsável;
4. produzir um rascunho de resposta;
5. enviar respostas simples automaticamente;
6. apoiar decisões de revisão de nota, benefício financeiro ou medidas acadêmicas.

## Objetivo

Quero responder a uma pergunta: **esse problema deveria realmente ser resolvido com IA?** Para cada atividade, analiso se um LLM é adequado, se uma solução mais simples resolve, quais são os riscos e onde a revisão humana é indispensável. A análise completa fica em [`MEMORANDO_TECNICO.md`](MEMORANDO_TECNICO.md).

## Estrutura

```
├── README.md               visão geral do projeto
├── MEMORANDO_TECNICO.md    análise, testes, riscos e recomendação
├── prompts/                versões dos prompts (v1, v2, v3)
└── testes/                 exemplos fictícios e resultados
```

## Ferramentas

- Ollama local com o modelo `qwen3.5:4b` (e/ou uma interface de IA, quando indicado)
- Markdown e Git/GitHub

O foco do projeto é a análise, não o código.

## Como reproduzir

1. Instale o [Ollama](https://ollama.com) e baixe o modelo: `ollama pull qwen3.5:4b`.
2. Abra um prompt da pasta `prompts/` e substitua o campo da mensagem por um exemplo de `testes/`.
3. Rode com `ollama run qwen3.5:4b` e compare a resposta com o resultado esperado registrado em `testes/`.

## Dados

Todas as mensagens, nomes e números usados aqui são **fictícios**. Nenhum dado real de estudante foi utilizado.

## Andamento

| Nível | Período | Tag |
|---|---|---|
| Básico | 07/12 a 13/12/2026 | `p1-basico` |
| Intermediário | 14/12 a 20/12/2026 | `p1-intermediario` |
| Avançado | 21/12 a 27/12/2026 | `p1-avancado` |

## Links

- Vídeo: *(a incluir na semana 4)*

## Autor

Anderson Oliveira Alves — capacitação TrendsIA, Instituto Hardware Br.
