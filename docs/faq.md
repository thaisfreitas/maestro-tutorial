# FAQ: dúvidas frequentes

**Setup e ambiente**

**1. Preciso saber programar?**
Não. Os fluxos são YAML. JavaScript é opcional para lógica avançada.

**2. "maestro: command not found" depois de instalar.**
Feche e reabra o terminal. Se persistir, adicione `$HOME/.maestro/bin` ao PATH (`~/.zshrc` ou `~/.bashrc`).

**3. Qual versão do Java?**
Java **17 ou superior**. Confira com `java -version` e garanta que o `JAVA_HOME` aponta para ela.

**4. Funciona no Windows?**
Sim, nativamente (zip do GitHub + PATH) ou via WSL. No WSL o emulador roda no Windows, então é preciso conectar o adb entre os dois. Para iniciantes, o Windows nativo é mais simples.

**5. "No devices found" / o Maestro não acha o emulador.**
Rode `adb devices`: o emulador precisa aparecer como `device` (não `offline`/`unauthorized`). Se necessário: `adb kill-server && adb start-server`. Com vários dispositivos, use `maestro test --udid emulator-5554 ...`.

**6. Posso usar celular físico?**
Android, sim: ative Depuração USB e confira em `adb devices`. iOS físico não é suportado localmente, só simulador.

**7. Preciso do código-fonte do app?**
Não. O Maestro é black-box: só precisa do app instalado e do `appId`.

**Escrevendo fluxos**

**8. Como descubro o appId?**
`adb shell pm list packages | grep <parte-do-nome>`, ou no Maestro Studio.

**9. Como descubro o id ou o texto de um elemento?**
`maestro studio` (clique no elemento) ou `maestro hierarchy`.

**10. Texto ou id: qual usar?**
Prefira **id**: não muda com idioma nem com copy. Use texto quando não houver id, de preferência com regex.

**11. Preciso colocar esperas/`sleep`?**
Normalmente não: o Maestro espera a tela estabilizar. Para algo lento (ex.: carregamento de rede), use `extendedWaitUntil: visible: "X" timeout: 10000`. Evite esperas fixas.

**12. O elemento está fora da tela.**
Use `scrollUntilVisible` (com `direction` e `timeout`).

**13. O `tapOn` clicou no elemento errado.**
Há mais de um match. Use um seletor mais específico (`id`), `index`, ou relativos como `below:`/`above:`/`childOf:`.

**14. O `inputText` não digitou nada.**
O campo precisa estar com foco: dê `tapOn` nele antes. Para apagar o texto: `eraseText`.

**15. Como lidar com popups que às vezes aparecem (permissão, rating)?**
`tapOn` com `optional: true`, ou `runFlow` com `when: visible: "..."`.

**16. Como evitar que um teste dependa do outro?**
`launchApp: clearState: true` no início de cada fluxo.

**17. Como passar senha ou dados sem deixar no arquivo?**
`maestro test -e USER=x -e PASS=y fluxo.yaml` e, no YAML, `${USER}` / `${PASS}`.

**Execução e resultados**

**18. Onde ficam os logs e prints de falha?**
Por padrão em `~/.maestro/tests/<data-hora>/`, inclusive os prints do `takeScreenshot` (em `<fluxo>/takeScreenshot/`). Neste projeto usamos `--test-output-dir evidencias` (já embutido no `scripts/run.sh` e nos scripts do `package.json`), então tudo fica em `evidencias/`.

**19. Como gero relatório para o CI?**
`maestro test flows/ --format junit --output report.xml` (também existe `--format html`).

**20. Dá para rodar em paralelo?**
Sim, com sharding (`--shard-split N`) e vários emuladores, ou no Maestro Cloud.

**21. Maestro Studio aberto e `maestro test` não roda.**
Os dois disputam o dispositivo e o teste falha com `Device server died ... UNAVAILABLE`. Encerre o Studio (`Ctrl+C` no terminal; no app desktop, `⌘Q`, pois fechar a janela não basta). O mesmo erro aparece se **outro** `maestro test` estiver rodando no mesmo emulador.

**22. Funciona com Flutter / React Native / WebView?**
Sim. Em Flutter, use `Semantics` / `semanticsLabel` para expor ids. Em React Native, `testID`.

**23. Maestro é pago?**
O framework e o CLI são **open source e gratuitos**. O **Maestro Cloud** (execução gerenciada na nuvem) é pago.

**24. Maestro substitui o Appium?**
Depende. Para E2E de fluxos críticos com time misto, o Maestro costuma ser mais produtivo. Para lógica complexa, integração com frameworks existentes ou controle fino, o Appium ainda é forte. Muitos times usam os dois.

**25. O teste ficou instável (flaky). E agora?**
Verifique seletores ambíguos, dados que mudam (use regex), popups opcionais e dependência de rede. Use o retry automático do Maestro e `extendedWaitUntil` em vez de esperas fixas.

**26. "DeviceServerDiedException ... during 'deviceInfo'"**
Sobrou um processo do driver do Maestro no emulador, da execução anterior. Rode `adb shell am force-stop dev.mobile.maestro` antes do teste (o `scripts/run.sh` já faz isso). Se continuar: `npm run reset-driver`, que reinstala o driver. Também acontece se **duas execuções** (ou Studio + teste) usarem o mesmo emulador ao mesmo tempo.

**27. O `scrollUntilVisible` não acha um título dentro do artigo.**
O conteúdo do artigo é uma WebView: elementos fora da tela aparecem com altura 0, e cada passo de rolagem é lento (a árvore de elementos é enorme). Com `speed` alto, o Maestro pode "pular" o elemento. Em páginas longas, navegue pelo sumário (botão "Contents"), como no fluxo 03.

