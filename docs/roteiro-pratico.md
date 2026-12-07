# Roteiro prático: o que rodar em cada bloco

Cola de comandos para a demonstração ao vivo, na ordem da aula. Cada bloco traz o **arquivo**, o **comando** e os **pontos para explicar**.

> 💡 Todo `npm run X` tem um equivalente com `maestro test ...`. Na aula, prefira digitar o `maestro test` (é o que a turma vai usar). O `npm run` é rede de segurança.

---

## Antes de começar (no dia, 20 min antes)

```bash
npm run check            # Java, adb, emulador, Maestro e app ok?
npm run flow:01          # aquece o emulador e o driver do Maestro
npm run clean            # apaga as evidências do aquecimento
```

Abra: emulador · terminal com fonte grande · VS Code nesta pasta.

---

## Bloco 3: Setup (15 min)

```bash
java -version
adb devices
maestro --version
adb shell pm list packages org.wikipedia
```

Ou, de uma vez: `npm run check`.

---

## Bloco 4: Primeiro fluxo (15 min)

**1. O menor teste possível:** [`flows/00_hello_maestro.yaml`](../flows/00_hello_maestro.yaml)

```bash
maestro test flows/00_hello_maestro.yaml
```

- Duas partes separadas por `---`: configuração (`appId`) e passos.
- Como achar o `appId`: `adb shell pm list packages | grep wiki`.

**2. Versão completa:** [`flows/01_abrir_app.yaml`](../flows/01_abrir_app.yaml)

```bash
maestro test flows/01_abrir_app.yaml
```

- `clearState: true`: app "zerado". Teste bom é teste independente.
- `extendedWaitUntil`: espera até a tela carregar (com limite).
- `repeat` + `while`: toca em "Forward" enquanto aparecer, sem contar quantas telas são.
- `optional: true`: se não aparecer, segue.
- `assertVisible`: **é aqui que vira teste.**

**3. Erro proposital:** [`flows/extras/90_erro_proposital.yaml`](../flows/extras/90_erro_proposital.yaml)

```bash
maestro test flows/extras/90_erro_proposital.yaml     # ou: npm run erro
```

- Espera automática → falha → mostra **qual passo** quebrou.
- Print e log da falha: caminho impresso no fim ("Debug output").

**4. Modo contínuo** (roda de novo a cada vez que salva):

```bash
maestro test -c flows/01_abrir_app.yaml
```

✅ Checkpoint: "👍 quem viu o fluxo 01 passar verde."

---

## Bloco 5: Maestro Studio (8 min)

```bash
maestro studio       # ou: npm run studio
```

- Clique num elemento → text, id e comandos prontos para copiar.
- Mostre o **campo de busca**: id `org.wikipedia:id/search_src_text`.
- Regra prática: **id > texto > posição**.
- Alternativa em texto: `maestro hierarchy`.
- ⚠️ **Feche o Studio (`Ctrl+C`)** antes de rodar `maestro test`.

---

## Bloco 6: Fluxo de busca (15 min)

[`flows/02_buscar_artigo.yaml`](../flows/02_buscar_artigo.yaml)

```bash
maestro test flows/02_buscar_artigo.yaml
maestro test flows/          # roda a pasta inteira (00 a 03)
```

- `tapOn: "Search"` (aba) → `runFlow` com `when` fecha o aviso "A Faster way to Search" **se** aparecer.
- `inputText` digita no campo **com foco**, por isso tocamos no campo antes.
- Texto é **regex**: `".*South America.*"` = "contém South America".
- Ambiguidade: há vários "Brazil" na tela (o campo também!). Tocamos na descrição única "Country in South America".
- `maestro test flows/`: roda os `.yaml` do nível de cima, na ordem do [`flows/config.yaml`](../flows/config.yaml).

✅ Checkpoint: "👍 quem viu `4/4 Flows Passed`."

---

## Bloco 7: Subfluxo, scroll e evidência (12 min)

Arquivos:

- [`flows/subflows/abrir_app_limpo.yaml`](../flows/subflows/abrir_app_limpo.yaml): o onboarding vira "função".
- [`flows/subflows/buscar_e_abrir_artigo.yaml`](../flows/subflows/buscar_e_abrir_artigo.yaml): subfluxo **com parâmetros** (`TERMO`, `RESULTADO`).
- [`flows/03_scroll_e_evidencia.yaml`](../flows/03_scroll_e_evidencia.yaml)

```bash
maestro test flows/03_scroll_e_evidencia.yaml --test-output-dir evidencias
```

- `runFlow`: caminho **relativo ao arquivo atual**. Subfluxos ficam em subpasta para não rodarem sozinhos.
- `scrollUntilVisible` na lista do sumário ("Contents") até "Geography".
- **Seletor combinado** `id` + `text`: o título no artigo também se chama "Geography"; o `id` garante que tocamos no item do sumário.
- `assertVisible: id: "Geography"`: no artigo, cada título de seção tem o próprio nome como id.
- `takeScreenshot: brasil_geografia` → `evidencias/<data-hora>/03 - Scroll e evidência/takeScreenshot/brasil_geografia.png`.
- `scroll` (uma tela) e `back` (botão voltar).

Bônus, relatório para CI:

```bash
maestro test flows/ --format junit --output reports/junit.xml      # ou: npm test
maestro test flows/ --format html  --output reports/report.html    # ou: npm run report
```

✅ Checkpoint: "👍 quem achou o `brasil_geografia.png`."

---

## Bloco 8: Desafio em duplas (12 min)

Enunciado (projetar): [`flows/desafio/README.md`](../flows/desafio/README.md)

Aos 9 minutos, mostrar a solução:

```bash
maestro test flows/desafio/solucao/desafio_solucao.yaml                     # npm run desafio
maestro test -e TERMO=Kotlin flows/desafio/solucao/desafio_solucao.yaml     # npm run desafio:kotlin
```

- `env:` no topo = valor padrão; `-e` na linha de comando sobrescreve.

---

## Bloco 9: Boas práticas + próximos passos (8 min)

**Tags**, para separar suítes:

```bash
maestro test flows/ --include-tags smoke         # npm run smoke
```

**Extras** (mostrar o YAML, rodar se der tempo, com `npm run extras`):

| Arquivo | Mostra |
|---|---|
| [`91_condicional_e_repeat.yaml`](../flows/extras/91_condicional_e_repeat.yaml) | `runFlow` + `when` + `label`, `eraseText`, `assertNotVisible`, `repeat: times` |
| [`92_dados_com_javascript.yaml`](../flows/extras/92_dados_com_javascript.yaml) | `runScript` (arquivo .js), `output`, `evalScript` |
| [`93_copiar_texto.yaml`](../flows/extras/93_copiar_texto.yaml) | `copyTextFrom`, `pasteText`, `${maestro.copiedText}` |

**CI:** abrir [`.github/workflows/maestro.yml`](../.github/workflows/maestro.yml) e mostrar: Java → Maestro → emulador → `maestro test` → artefatos.

---

## Se algo der errado ao vivo

| Sintoma | Ação |
|---|---|
| `DeviceServerDiedException ... during 'deviceInfo'` | Sobrou um driver da execução anterior. Use `./scripts/run.sh` (já trata isso) ou `npm run reset-driver` |
| Fluxo para no onboarding | Versão diferente do app: conferir os botões no `maestro studio` |
| Textos não batem | Emulador em outro idioma: Settings › System › Languages › English (US) |
| `maestro test` não conecta | O Maestro Studio está aberto? Feche com `Ctrl+C` |
| Tudo travado | `adb kill-server && adb start-server`; em último caso, Cold Boot do emulador |
