#!/usr/bin/env bash
# Roda o Maestro com os padrões do projeto:
#  - encerra o driver do Maestro que tenha sobrado no emulador
#    (evita o erro "DeviceServerDiedException ... during 'deviceInfo'")
#  - salva prints, logs e takeScreenshot em ./evidencias
#
# Uso: ./scripts/run.sh flows/01_abrir_app.yaml
#      ./scripts/run.sh flows/ --include-tags smoke
#      ./scripts/run.sh -e TERMO=Kotlin flows/desafio/solucao/desafio_solucao.yaml
set -euo pipefail
cd "$(dirname "$0")/.."

adb shell am force-stop dev.mobile.maestro >/dev/null 2>&1 || true
adb shell am force-stop dev.mobile.maestro.test >/dev/null 2>&1 || true
sleep 1   # dá tempo do processo antigo morrer de fato

exec maestro test --test-output-dir evidencias "$@"
