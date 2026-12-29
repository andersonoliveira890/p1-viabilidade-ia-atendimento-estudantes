# Testes

Mensagens fictícias de estudantes e resultados obtidos com cada versão do prompt.

- Semana 1: `exemplos_v1.md`, `rodar_v1.ps1` e `resultados_v1.md` (3 exemplos com o v1)
- Semana 2: `casos_s2.json` (10 casos com resultado esperado), `rodar_casos.ps1` e `resultados_s2_v1.md`, `resultados_s2_v2.md`, `resultados_s2_v3.md`
- Semana 4: `resultados_s2_v3_repeticao.md` (segunda execução do v3, em 29/12, para comparar com a primeira)

Para rodar uma versão: `powershell -ExecutionPolicy Bypass -File testes\rodar_casos.ps1 -Versao v3`