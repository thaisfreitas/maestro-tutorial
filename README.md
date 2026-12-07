# Tutorial Maestro: automação mobile Android na prática

Projeto prático da aula **Automação Mobile Android com [Maestro](https://maestro.dev)**. Testes de UI end-to-end escritos em YAML, rodando no app **Wikipedia para Android** (`org.wikipedia`).

```yaml
appId: org.wikipedia
---
- launchApp
- tapOn: "Search"
- inputText: "Brazil"
- assertVisible: ".*South America.*"
```

---

## Pré-requisitos

| | Ferramenta | Conferir com |
|---|---|---|
| ① | Java **17+** | `java -version` |
| ② | Android SDK + emulador (Pixel, API 34, idioma **English (US)**) | `adb devices` |
| ③ | Maestro CLI | `maestro --version` |
| ④ | App Wikipedia no emulador | `adb shell pm list packages org.wikipedia` |
| ⑤ | Node.js (só para os atalhos `npm run`) | `node -v` |

Passo a passo de instalação (macOS e Windows): [docs/checklist-pre-aula.md](docs/checklist-pre-aula.md).

## Começando

```bash
git clone <url-deste-repositorio>
cd maestro-tutorial

npm run check            # confere os pré-requisitos ①–④
npm run install-app      # instala o Wikipedia no emulador (baixa o APK se precisar)
npm test                 # roda a suíte inteira
```

> Não precisa de `npm install`: o `package.json` só guarda atalhos e não tem dependências.
>
> **Windows:** os atalhos chamam scripts bash, então rode-os no **Git Bash** ou no WSL. No PowerShell, use os comandos `maestro test ...` da tabela abaixo diretamente.

## Estrutura

```
maestro-tutorial/
├── flows/
│   ├── config.yaml                  # workspace: quais fluxos rodam e em que ordem
│   ├── 00_hello_maestro.yaml        # o menor teste possível
│   ├── 01_abrir_app.yaml            # onboarding + primeiro assert
│   ├── 02_buscar_artigo.yaml        # busca, regex, popup condicional
│   ├── 03_scroll_e_evidencia.yaml   # subfluxos, scroll, print
│   ├── subflows/                    # passos reutilizáveis (não rodam sozinhos)
│   │   ├── abrir_app_limpo.yaml
│   │   └── buscar_e_abrir_artigo.yaml   # recebe TERMO e RESULTADO
│   ├── desafio/
│   │   ├── README.md                # enunciado do desafio
│   │   └── solucao/desafio_solucao.yaml
│   ├── extras/                      # próximos passos (90 falha de propósito)
│   └── scripts/sortear_pais.js      # JavaScript usado pelo extra 92
├── scripts/                         # check-env, install-app, run, reset-driver
├── docs/
│   ├── roteiro-pratico.md           # o que rodar em cada bloco da aula
│   ├── checklist-pre-aula.md        # preparação do ambiente
│   └── faq.md                       # dúvidas frequentes
├── app/                             # onde fica o APK (ignorado pelo git)
├── .github/workflows/maestro.yml    # exemplo de CI no GitHub Actions
└── package.json                     # atalhos (npm run)
```

## Os fluxos

| Fluxo | O que ensina | Atalho | Comando Maestro |
|---|---|---|---|
| [00_hello_maestro](flows/00_hello_maestro.yaml) | Anatomia: `appId`, `---`, `launchApp` | `npm run flow:00` | `maestro test flows/00_hello_maestro.yaml` |
| [01_abrir_app](flows/01_abrir_app.yaml) | `clearState`, `extendedWaitUntil`, `repeat`/`while`, `optional`, `assertVisible` | `npm run flow:01` | `maestro test flows/01_abrir_app.yaml` |
| [02_buscar_artigo](flows/02_buscar_artigo.yaml) | `runFlow` + `when`, `inputText`, `hideKeyboard`, regex, ambiguidade | `npm run flow:02` | `maestro test flows/02_buscar_artigo.yaml` |
| [03_scroll_e_evidencia](flows/03_scroll_e_evidencia.yaml) | subfluxo com parâmetros, `scrollUntilVisible`, seletor `id`+`text`, `takeScreenshot`, `scroll`, `back` | `npm run flow:03` | `maestro test flows/03_scroll_e_evidencia.yaml` |
| [desafio](flows/desafio/README.md) | Juntar tudo + variáveis (`env`, `-e`) | `npm run desafio` / `npm run desafio:kotlin` | `maestro test -e TERMO=Kotlin flows/desafio/solucao/desafio_solucao.yaml` |
| [90_erro_proposital](flows/extras/90_erro_proposital.yaml) | Como ler uma falha | `npm run erro` | `maestro test flows/extras/90_erro_proposital.yaml` |
| [91_condicional_e_repeat](flows/extras/91_condicional_e_repeat.yaml) | `label`, `eraseText`, `assertNotVisible`, `repeat: times` | `npm run extras` | `maestro test flows/extras/91_condicional_e_repeat.yaml` |
| [92_dados_com_javascript](flows/extras/92_dados_com_javascript.yaml) | `runScript`, `output`, `evalScript` | `npm run extras` | `maestro test flows/extras/92_dados_com_javascript.yaml` |
| [93_copiar_texto](flows/extras/93_copiar_texto.yaml) | `copyTextFrom`, `pasteText` | `npm run extras` | `maestro test flows/extras/93_copiar_texto.yaml` |

## Atalhos (`package.json`)

Rode `npm run` para ver a lista no terminal.

| Comando | O que faz |
|---|---|
| **Setup** | |
| `npm run check` | Confere Java, adb/emulador, Maestro e o app |
| `npm run install-app` | Instala o Wikipedia no emulador (baixa o APK se precisar) |
| `npm run studio` | Abre o Maestro Studio (feche com `Ctrl+C` antes de rodar testes) |
| `npm run hierarchy` | Imprime a árvore de elementos da tela atual |
| **Fluxos da aula** | |
| `npm run flow:00` … `npm run flow:03` | Roda um fluxo específico |
| `npm test` | Roda a suíte inteira (`flows/`) + relatório JUnit em `reports/junit.xml` |
| `npm run smoke` | Só os fluxos com a tag `smoke` |
| `npm run report` | Roda a suíte e gera `reports/report.html` |
| **Desafio e extras** | |
| `npm run desafio` | Solução do desafio (Python) |
| `npm run desafio:kotlin` | Mesmo fluxo com `-e TERMO=Kotlin` |
| `npm run erro` | Erro proposital (o teste falha, o comando não) |
| `npm run extras` | Fluxos 91, 92 e 93 |
| **Manutenção** | |
| `npm run reset-driver` | Corrige `DeviceServerDiedException` (reinstala o driver) |
| `npm run clean` | Apaga `evidencias/` e `reports/` |

Os atalhos de teste usam [`scripts/run.sh`](scripts/run.sh), que:

1. encerra um driver do Maestro que tenha sobrado no emulador (evita `DeviceServerDiedException`);
2. grava prints, logs e `takeScreenshot` em **`evidencias/`** (`--test-output-dir`).

Ao rodar `maestro test` direto, sem o script, os prints vão para `~/.maestro/tests/<data-hora>/`.

## Boas práticas aplicadas aqui

1. **Um fluxo = uma jornada**, independente (`clearState: true`).
2. **Todo fluxo termina com `assert`.**
3. **DRY:** onboarding e busca em [`subflows/`](flows/subflows/), com parâmetros.
4. **Seletores estáveis:** id quando existe, texto/regex quando não; `id` + `text` para desfazer ambiguidade.
5. **Sem esperas fixas:** `extendedWaitUntil` e esperas automáticas no lugar de `sleep`.
6. **Dados fora do YAML:** `-e VAR=valor` / variáveis do CI.
7. **Tags** (`smoke`, `regression`, `extras`) para montar suítes.

## CI

[`.github/workflows/maestro.yml`](.github/workflows/maestro.yml) sobe um emulador no GitHub Actions, instala o app, roda `flows/` e publica `reports/` + `evidencias/` como artefato. Disparo manual: **Actions › Maestro E2E › Run workflow**.

## Versões validadas

| | |
|---|---|
| Maestro CLI | 2.13.0 |
| Wikipedia (Android) | `r/50606-r-2026-09-09` (via `maestro download-samples`) |
| Emulador | Pixel 9, API 37, en-US |

Os textos e ids vêm da versão em inglês do app e podem mudar entre versões. Se algo quebrar, confira no `maestro studio`.

## Problemas?

Veja o [FAQ](docs/faq.md). Os mais comuns:

| Sintoma | Solução |
|---|---|
| `DeviceServerDiedException` | `npm run reset-driver` |
| `maestro test` não conecta | Feche o Maestro Studio (`Ctrl+C`) |
| Textos não batem | Emulador em inglês: Settings › System › Languages |
| `INSTALL_FAILED_...` | `adb uninstall org.wikipedia` e `npm run install-app` |

## Referências

- Documentação: https://docs.maestro.dev
- Repositório do Maestro: https://github.com/mobile-dev-inc/maestro
- Exemplo oficial: [Advanced Wikipedia on Android](https://docs.maestro.dev/examples/real-world-examples/advanced-wikipedia-on-android)
