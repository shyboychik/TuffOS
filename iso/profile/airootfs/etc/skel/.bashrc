# ~/.bashrc — TuffOS
#

# HyFetch — основной системный fetch-инструмент.
# Запускается только в интерактивном терминале, один раз на сессию.
# Не запускается в неинтерактивных shell, скриптах и во вложенных shell.
# Интерактивный SSH работает (отсекается через $- == *i* и -t 0).
# Fastfetch остаётся доступным вручную: fastfetch
if [[ $- == *i* ]] && [[ -z "${HYFETCH_RAN:-}" ]] && [[ -t 0 ]] && command -v hyfetch >/dev/null 2>&1; then
    export HYFETCH_RAN=1
    hyfetch
fi
