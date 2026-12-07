# App-alvo: Wikipedia para Android

- **appId:** `org.wikipedia`
- **Versão validada:** `r/50606-r-2026-09-09` (a do `maestro download-samples` com Maestro 2.13.0)

Os APKs **não vão para o git** (são grandes). Para instalar no emulador:

```bash
npm run install-app
```

O script procura, nesta ordem:

1. `app/wikipedia.apk` (coloque aqui o APK do drive da turma)
2. `app/samples/wikipedia.apk` (já baixado antes)
3. Se nenhum existir, roda `maestro download-samples` dentro de `app/` (cerca de 380 MB)

Sem o `npm`:

```bash
cd app && maestro download-samples && cd ..
adb install app/samples/wikipedia.apk
```

> `samples/` traz `wikipedia.apk` e `sample.apk`, que são o mesmo app. Os `.zip` são a versão iOS (simulador).
