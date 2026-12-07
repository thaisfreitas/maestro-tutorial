#!/usr/bin/env bash
# Use quando o Maestro falhar com "DeviceServerDiedException" mesmo após o run.sh.
# Remove o driver do Maestro do emulador; ele é reinstalado sozinho na próxima execução.
set -uo pipefail
adb kill-server && adb start-server
adb uninstall dev.mobile.maestro.test || true
adb uninstall dev.mobile.maestro || true
adb devices
