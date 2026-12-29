# TuffOS

Дистрибутив Linux на базе Arch Linux / CachyOS с графическим установщиком.

## Состав проекта

- `iso/profile/` — профиль Archiso (airootfs, списки пакетов, загрузчики, pacman.conf)
- `packages/` — кастомный пакет `calamares` и локальный репозиторий `tuffos-local`
- `branding/` — оформление установщика и системы
- `build.sh` — скрипт сборки ISO

## Технологии

- Archiso (mkarchiso) — сборка Live-ISO
- Calamares 3.4.2-2 — графический установщик
- KDE Plasma — рабочее окружение Live-сессии
- systemd, SDDM, NetworkManager
- pacman, CachyOS репозитории (v3 архитектура)

## Зависимости для сборки

- `archiso` (предоставляет `mkarchiso`)
- `pacman`
- Права root для запуска `mkarchiso` (использует chroot)

## Сборка ISO

```bash
./build.sh
```

Скрипт:
1. Определяет корень проекта по своему расположению
2. Подставляет путь к `packages/repo` во временный `pacman.conf` (плейсхолдер `@TUFFOS_REPO_DIR@` в `iso/profile/pacman.conf`)
3. Запускает `mkarchiso -w <work> -o <out> -C <pacman.conf> iso/profile`

Рабочий и выходной каталоги настраиваются через переменные окружения `TUFFOS_WORK_DIR` и `TUFFOS_OUT_DIR` (по умолчанию `./work` и `./out`).

## Проверка в QEMU (UEFI)

Проверено пользователем вручную: `build.sh` собирает ISO, установка в QEMU с UEFI проходит, `liveuser` удаляется, `sudo` и `pacman` работают.

## Структура

```
iso/profile/
  pacman.conf         — конфигурация пакетов для сборки (с плейсхолдером репозитория)
  profiledef.sh       — параметры профиля Archiso
  packages.x86_64     — список пакетов Live-ISO
  airootfs/           — файловая система Live-сессии
  syslinux/           — загрузчик BIOS
  efiboot/            — загрузчик UEFI (systemd-boot)
```

## Ограничения

- Локальный репозиторий `tuffos-local` в `pacman.conf` использует плейсхолдер `@TUFFOS_REPO_DIR@`, который подставляется `build.sh` перед запуском `mkarchiso`.
- Сборку и запуск `mkarchiso` выполняет только пользователь вручную (см. CLAUDE.md).
