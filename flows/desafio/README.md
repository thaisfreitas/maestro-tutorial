# 🧩 Desafio em duplas (12 min)

Crie o arquivo `pratica/04_desafio.yaml` que:

1. Abre o app limpo (reaproveite o subfluxo `../flows/subflows/abrir_app_limpo.yaml`)
2. Busca **"Python"**
3. Valida que aparece um resultado contendo **"programming language"**
4. Abre esse artigo e valida que ele abriu
5. Vai até a seção **"History"** e tira um print

```bash
maestro test pratica/04_desafio.yaml
```

**Bônus 1:** parametrize o termo com variável:

```bash
maestro test -e TERMO="Kotlin" pratica/04_desafio.yaml
```

e, no YAML, use `inputText: ${TERMO}` (com `env: TERMO: "Python"` no topo como valor padrão).

**Bônus 2:** reaproveite o subfluxo [`subflows/buscar_e_abrir_artigo.yaml`](../subflows/buscar_e_abrir_artigo.yaml) (ele recebe `TERMO` e `RESULTADO`).

<details>
<summary>💡 Dica 1 (abra se travar)</summary>

O texto do seletor é **regex**: `".*programming language.*"` casa com "General-purpose programming language" e outras variações.
</details>

<details>
<summary>💡 Dica 2: como chegar na seção</summary>

O corpo do artigo é uma WebView longa, e rolar até "History" pode estourar o tempo. Faça como no fluxo 03: toque em **"Contents"** (sumário) e role a **lista do sumário** com `scrollUntilVisible`, usando `id: "org.wikipedia:id/page_toc_item_text"` + `text: "History"`.
</details>

A solução está em [`solucao/desafio_solucao.yaml`](solucao/desafio_solucao.yaml). Não espie antes do tempo! 😉
