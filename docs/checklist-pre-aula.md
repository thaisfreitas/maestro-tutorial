# ✅ Checklist pré-aula: Automação Mobile com Maestro

> Guia para preparar o ambiente antes da aula. Depois de clonar este repositório, `npm run check` confere tudo de uma vez.

Prepare o ambiente **antes da aula** (de 30 a 60 min). Até **um dia antes**, mande no grupo um print do **teste final** (no fim deste guia).

**Requisitos:** macOS ou Windows 10/11 (64 bits) · 8 GB de RAM (16 GB ideal) · 15 GB livres em disco · permissão de administrador · internet.

## 0. Qual terminal usar
- **macOS:** app **Terminal** (zsh). As configurações de PATH ficam em `~/.zshrc`; para editar: `open -e ~/.zshrc`; para recarregar sem fechar o terminal: `source ~/.zshrc`.
- **Windows:** **PowerShell**. As variáveis de ambiente se configuram em: tecla Windows › *variáveis de ambiente* › **Editar as variáveis de ambiente do sistema** › **Variáveis de Ambiente…**

> **Regra de ouro:** depois de instalar algo ou mexer no PATH, **feche e abra o terminal de novo** (no Mac também vale `source ~/.zshrc`).
>
> **Mac:** rode cada comando que grava no `~/.zshrc` **uma vez só**: repetir duplica a linha. Para ver o que já está lá: `grep -n "export" ~/.zshrc`

## 1. Java 17 ou superior
Já tem? `java -version` mostrando 17, 21 ou mais → pule para o passo 2.

**macOS**
1. Tenha o Homebrew (brew.sh).
2. Instale e confira onde ficou (deve mostrar o caminho do arquivo `java`):
```bash
brew install openjdk@17
ls "$(brew --prefix openjdk@17)/bin/java"
```
3. Adicione ao final do `~/.zshrc` (uma vez só) e recarregue:
```bash
cat >> ~/.zshrc <<'EOF'
export JAVA_HOME="$(brew --prefix openjdk@17)/libexec/openjdk.jdk/Contents/Home"
export PATH="$JAVA_HOME/bin:$PATH"
EOF
source ~/.zshrc
```
Sem Homebrew? Baixe o instalador `.dmg` no site oficial (link abaixo) e use `export JAVA_HOME=$(/usr/libexec/java_home)` no `~/.zshrc`.

**Windows**
1. Baixe o **JDK 17 ou superior** (instalador x64 `.msi`) no site oficial: https://www.oracle.com/java/technologies/downloads/
2. Instale com as opções padrão.
3. Em Variáveis de Ambiente › Variáveis de usuário › **Novo**: nome `JAVA_HOME`, valor a pasta do JDK (ex.: `C:\Program Files\Java\jdk-17`).
4. **Path** › **Editar** › **Novo** › `%JAVA_HOME%\bin`

✔ **Conferir:** `java -version` mostra `openjdk version "17…"` (ou superior) e `echo $JAVA_HOME` mostra o caminho do JDK (Windows: `echo $env:JAVA_HOME`).

## 2. Android Studio, emulador e adb
1. Instale o **Android Studio**: https://developer.android.com/studio
2. **Abra o Android Studio e conclua o assistente inicial** (Setup Wizard › **Standard** › aceite as licenças › **Finish**). É ele que baixa o Android SDK e o adb: só instalar o Android Studio não basta. Pulou o assistente? **More Actions › SDK Manager** › SDK Platforms: Android 14 (API 34) › SDK Tools: Android SDK Platform-Tools e Android Emulator › **Apply**.
3. Confira se o SDK foi baixado (deve listar o arquivo `adb`): Mac `ls ~/Library/Android/sdk/platform-tools` · Windows `ls $env:LOCALAPPDATA\Android\Sdk\platform-tools`
4. **More Actions › Virtual Device Manager › Create Device › Pixel 7 › API 34**. Mac com chip Apple: imagem **arm64-v8a**; Mac Intel e Windows: **x86_64**.
5. Ligue o emulador e mude o idioma: **Settings › System › Languages › English (United States)**.
6. Coloque o adb no PATH:
   - **macOS** (uma vez só): `echo 'export PATH="$HOME/Library/Android/sdk/platform-tools:$PATH"' >> ~/.zshrc` e depois `source ~/.zshrc`
   - **Windows:** Path › Editar › Novo › `%LOCALAPPDATA%\Android\Sdk\platform-tools`. Emulador não abre? Ative a virtualização (Intel VT-x / AMD-V) na BIOS e o recurso **Plataforma do Hipervisor do Windows**.

✔ **Conferir:** `adb --version` mostra `Android Debug Bridge version …` e, com o emulador ligado, `adb devices` lista `emulator-5554   device`.

## 3. Maestro CLI
**macOS**
```bash
curl -fsSL "https://get.maestro.mobile.dev" | bash
```
O instalador põe o Maestro em `~/.maestro/bin` e **já adiciona ao PATH sozinho**. Rode `source ~/.zshrc` em seguida. Só se aparecer *command not found*, adicione ao `~/.zshrc`: `export PATH="$HOME/.maestro/bin:$PATH"`

**Windows**
1. Baixe: https://github.com/mobile-dev-inc/maestro/releases/latest/download/maestro.zip
2. Extraia em `C:\` (fica `C:\maestro\bin`).
3. Path › Editar › Novo › `C:\maestro\bin`

✔ **Conferir:** `maestro --version` mostra a versão (ex.: `2.13.0`).

> **Normal na 1ª execução:** o Maestro avisa *"Anonymous analytics enabled"* e mostra uma caixa sobre *"Analyze with AI"*. Não é erro. Para desligar as estatísticas: Mac `echo 'export MAESTRO_CLI_NO_ANALYTICS=1' >> ~/.zshrc` · Windows `setx MAESTRO_CLI_NO_ANALYTICS 1`

## 4. App-alvo: Wikipedia no emulador
Com o emulador ligado, numa pasta da sua escolha:
```bash
maestro download-samples
adb install samples/wikipedia.apk      # Windows: adb install samples\wikipedia.apk
```
A pasta `samples` traz `wikipedia.apk` e `sample.apk`: são o mesmo app. O `adb install` deve responder `Success`. Alternativas: o APK do link da turma ou arrastar o `.apk` para a janela do emulador. Erro `INSTALL_FAILED_UPDATE_INCOMPATIBLE`? `adb uninstall org.wikipedia` e instale de novo.

✔ **Conferir:** o app Wikipedia abre no emulador; pelo terminal, `adb shell pm list packages org.wikipedia` mostra `package:org.wikipedia`.

## 5. Editor
VS Code (code.visualstudio.com) ou outro. Extensão recomendada: **YAML** (Red Hat).

## 6. Projeto da aula
Baixe o projeto com os fluxos prontos: **[link do repositório da turma]** (`git clone` ou **Download ZIP**) e, com o emulador ligado:
```bash
cd maestro-tutorial
maestro test flows/01_abrir_app.yaml
```
✔ **Conferir:** o app abre sozinho, passa pelas telas de boas-vindas e o terminal termina com `[Passed] 01 - Abrir o app`. Se isso funcionou, seu ambiente está 100% pronto. (Tem Node.js? `npm run check` confere os passos 1 a 4 de uma vez.)

## ✓ Teste final: mande o print no grupo
Num terminal **novo**, com o emulador ligado (mande também o print do `[Passed]` do passo 6):
```bash
java -version
adb --version
adb devices
maestro --version
```
| Se aparecer… | Faça |
|---|---|
| `command not found` / "não é reconhecido como comando" | PATH errado: revise o passo e reabra o terminal |
| `emulator-5554 offline` | Device Manager › menu ⋮ › **Cold Boot Now** |
| Nenhum dispositivo no `adb devices` | Ligue o emulador e rode `adb kill-server`, depois `adb devices` |
| Linha repetida no `~/.zshrc` | Não quebra nada; para limpar: `open -e ~/.zshrc` e apague as cópias |
| Java menor que 17 | Confira o `JAVA_HOME` (passo 1) |

Travou? Chegue 15 min antes ou faça dupla com alguém na aula. 🙂
