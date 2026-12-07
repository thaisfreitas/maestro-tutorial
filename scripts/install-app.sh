#!/usr/bin/env bash
# Instala o app Wikipedia (org.wikipedia) no emulador.
# Ordem de procura do APK:
#   1. caminho passado como argumento:  ./scripts/install-app.sh ~/Downloads/wikipedia.apk
#   2. app/wikipedia.apk                (ex.: baixado do drive da turma)
#   3. app/samples/wikipedia.apk        (baixado com "maestro download-samples")
set -euo pipefail
cd "$(dirname "$0")/.."

APK="${1:-}"
if [ -z "$APK" ]; then
  if   [ -f app/wikipedia.apk ];         then APK=app/wikipedia.apk
  elif [ -f app/samples/wikipedia.apk ]; then APK=app/samples/wikipedia.apk
  else
    echo "APK não encontrado. Baixando os samples oficiais do Maestro (~380 MB)..."
    (cd app && maestro download-samples)
    APK=app/samples/wikipedia.apk
  fi
fi

echo "Instalando $APK ..."
if ! adb install -r "$APK"; then
  echo "Falhou. Removendo versão antiga e tentando de novo..."
  adb uninstall org.wikipedia || true
  adb install "$APK"
fi
adb shell pm list packages org.wikipedia
