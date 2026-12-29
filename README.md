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

Quero responder a uma pergunta: **esse problema deveria realmente ser resolvido com IA?** Para cada atividade, analiso se um LLM é adequado, se uma solução mais simples resolve, quais são os riscos e onde a revisão humana é indispensável.

## Conclusão

Só a **classificação por assunto** justifica um LLM, e mesmo assim como sugestão revisada por um atendente. Encaminhamento, prioridade e apoio a decisões se resolvem melhor com regras, tabelas e formulários. Rascunhos e respostas automáticas não devem ser implementados agora. Proponho um piloto de 4 semanas da classificação, em modo sombra, com metas e critérios de parada.

A análise completa, com testes, riscos de LGPD e a proposta de piloto, está em [`MEMORANDO_TECNICO.md`](MEMORANDO_TECNICO.md).

## Estrutura

```
├── README.md               visão geral do projeto
├── MEMORANDO_TECNICO.md    análise, testes, riscos, recomendação e piloto
├── prompts/                prompts v1, v2 e v3 da classificação, com o motivo de cada mudança
└── testes/
    ├── exemplos_v1.md      3 exemplos da semana 1
    ├── casos_s2.json       10 casos de teste com resultado esperado
    ├── rodar_v1.ps1        script da semana 1
    ├── rodar_casos.ps1     roda uma versão do prompt em todos os casos e verifica os critérios
    └── resultados_*.md     respostas do modelo e avaliação
```

## Ferramentas

- Ollama local com o modelo `qwen3.5:4b-q4_K_M` (temperatura 0, thinking desligado)
- PowerShell (Windows) para rodar os testes
- Markdown e Git/GitHub
- Assistente de IA (Claude) no apoio à redação e aos scripts, conforme a seção 12 do memorando

O foco do projeto é a análise, não o código.

## Como reproduzir

1. Instale o [Ollama](https://ollama.com) e baixe o modelo: `ollama pull qwen3.5:4b-q4_K_M`.
2. Com o Ollama aberto, na pasta do repositório, rode uma versão do prompt nos 10 casos:
   ```powershell
   powershell -ExecutionPolicy Bypass -File testes\rodar_casos.ps1 -Versao v3
   ```
3. O resultado é salvo em `testes/resultados_s2_v3.md`, com a tabela dos critérios automáticos (K1 a K5) e as respostas completas.

Com temperatura 0 os resultados tendem a se repetir, mas podem variar um pouco entre versões do Ollama ou máquinas diferentes.

## Dados

Todas as mensagens, nomes e números usados aqui são **fictícios**. Nenhum dado real de estudante foi utilizado.

## Andamento

| Nível | Período | Tag | Conteúdo |
|---|---|---|---|
| Básico | 07/12 a 13/12/2026 | `p1-basico` | Fluxo atual, decomposição, 3 funcionalidades, prompt v1 |
| Intermediário | 14/12 a 20/12/2026 | `p1-intermediario` | Critérios, 10 casos de teste, prompts v2 e v3, comparação |
| Avançado (entrega final) | 21/12 a 29/12/2026 | `p1-avancado` | Riscos e LGPD, recomendações, piloto, memorando completo, repetição do teste do v3 e vídeo |

## Links

- Memorando técnico: [`MEMORANDO_TECNICO.md`](MEMORANDO_TECNICO.md)
- Vídeo (4min14s): https://youtu.be/XO1Xe8TgvoE

## Autor

Anderson Oliveira Alves — capacitação TrendsIA, Instituto Hardware Br.
