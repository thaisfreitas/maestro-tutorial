#!/usr/bin/env bash
# Confere os 4 pilares do ambiente: Java 17+, adb + emulador, Maestro CLI e o app.
set -uo pipefail

ok()   { printf "  \033[32m✔\033[0m %s\n" "$1"; }
fail() { printf "  \033[31m✘\033[0m %s\n     → %s\n" "$1" "$2"; ERROS=$((ERROS+1)); }
ERROS=0

echo "① Java 17+"
if command -v java >/dev/null 2>&1; then
  V=$(java -version 2>&1 | head -1 | sed -E 's/.*"([0-9]+).*/\1/')
  if [ "${V:-0}" -ge 17 ] 2>/dev/null; then ok "java $V"; else fail "java $V é menor que 17" "instale o JDK 17+ e ajuste o JAVA_HOME"; fi
else
  fail "java não encontrado" "macOS: brew install openjdk@17 · Windows: JDK 17+ do site oficial"
fi

echo "② adb + emulador"
if command -v adb >/dev/null 2>&1; then
  ok "$(adb --version | head -1)"
  DEV=$(adb devices | awk 'NR>1 && $2=="device" {print $1}' | head -1)
  if [ -n "$DEV" ]; then ok "dispositivo conectado: $DEV"; else fail "nenhum dispositivo 'device' no adb devices" "ligue o emulador; se estiver 'offline': Cold Boot Now"; fi
else
  fail "adb não encontrado" "coloque o Android SDK platform-tools no PATH"
fi

echo "③ Maestro CLI"
if command -v maestro >/dev/null 2>&1; then
  ok "maestro $(maestro --version 2>/dev/null | tail -1)"
else
  fail "maestro não encontrado" "curl -fsSL https://get.maestro.mobile.dev | bash  (depois reabra o terminal)"
fi

echo "④ App Wikipedia (org.wikipedia)"
if [ -n "${DEV:-}" ]; then
  if adb shell pm list packages org.wikipedia 2>/dev/null | grep -q "package:org.wikipedia$"; then
    ok "instalado ($(adb shell dumpsys package org.wikipedia | grep -m1 versionName | xargs))"
  else
    fail "app não instalado" "npm run install-app"
  fi
  LOC=$(adb shell getprop persist.sys.locale | tr -d '\r')
  if [ -z "$LOC" ] || [[ "$LOC" == en* ]]; then ok "idioma do emulador: ${LOC:-padrão (en-US)}"; else fail "idioma do emulador: $LOC" "Settings › System › Languages › English (United States)"; fi
fi

echo
if [ "$ERROS" -eq 0 ]; then echo "🎉 Tudo pronto para a aula!"; else echo "⚠️  $ERROS problema(s) encontrado(s)."; exit 1; fi
