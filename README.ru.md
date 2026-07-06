# nixos-dotfiles

[English version](README.en.md)

Персональный NixOS flake для рабочего Wayland-окружения на
[mangowc](https://github.com/DreamMaoMao/mangowc), Noctalia Shell, Home Manager,
Fish, Starship, Zen Browser и LazyVim.

![NixOS](https://img.shields.io/badge/NixOS-26.05-5277C3?style=for-the-badge&logo=nixos&logoColor=white)
![Flakes](https://img.shields.io/badge/Nix-Flakes-7EBAE4?style=for-the-badge&logo=nixos&logoColor=white)
![Home Manager](https://img.shields.io/badge/Home_Manager-26.05-4B8BBE?style=for-the-badge)
![Wayland](https://img.shields.io/badge/Wayland-mangowc-111111?style=for-the-badge)

## Что внутри

Этот репозиторий хранит всю конфигурацию системы в одном месте:

- системные модули NixOS: `hosts/nixos` и `modules/system`;
- пользовательские настройки Home Manager: `home.nix` и `modules/home`;
- конфиг Neovim/LazyVim: `config/nvim`;
- закрепленные версии зависимостей: `flake.lock`.

Текущие параметры системы:

| Параметр | Значение |
| --- | --- |
| Flake output | `nixosConfigurations.nixos` |
| Архитектура | `x86_64-linux` |
| Пользователь | `drksiden` |
| Домашняя папка | `/home/drksiden` |
| Часовой пояс | `Asia/Almaty` |
| Версия NixOS | `26.05` |

## Окружение

Конфиг собирает минимальное, быстрое и клавиатурно-ориентированное окружение:

- `mangowc` как Wayland compositor/window manager;
- `ly` как display manager;
- Noctalia Shell для launcher, control center, настроек, громкости, яркости и
  скриншотов;
- Zen Browser как браузер по умолчанию;
- Ghostty и Alacritty как терминалы;
- Nautilus, GVFS и Sushi для работы с файлами;
- Fish shell, `fzf`, Starship prompt и базовые aliases.

## Горячие клавиши

Основные бинды Mango из текущего конфига:

| Комбинация | Действие |
| --- | --- |
| `Super + Enter` | Открыть Ghostty |
| `Super + B` | Открыть Zen Browser |
| `Super + E` | Открыть Nautilus |
| `Super + Space` | Открыть launcher Noctalia |
| `Super + C` | Открыть control center Noctalia |
| `Super + ,` | Открыть настройки Noctalia |
| `Print` | Скриншот области |
| `Super + Print` | Скриншот всего экрана |
| `Super + 1..9` | Переключить тег |
| `Super + Shift + 1..9` | Перенести окно на тег |
| `Alt + Tab` | Overview |
| `Super + Q` | Закрыть окно |
| `Super + R` | Перезагрузить Mango config |

Скриншоты сохраняются в `~/Pictures/Screenshots`, копируются в буфер обмена и
проигрывают звук затвора через `pw-play`.

## Структура

```text
.
|-- flake.nix
|-- flake.lock
|-- home.nix
|-- hosts/
|   `-- nixos/
|       |-- configuration.nix
|       `-- hardware-configuration.nix
|-- modules/
|   |-- system/
|   |   |-- desktop.nix
|   |   |-- hardware.nix
|   |   |-- networking.nix
|   |   |-- nix.nix
|   |   |-- packages.nix
|   |   `-- users.nix
|   `-- home/
|       |-- browsers.nix
|       |-- dev.nix
|       |-- git.nix
|       |-- mango.nix
|       |-- noctalia.nix
|       |-- nvim.nix
|       |-- shell.nix
|       |-- starship.nix
|       `-- vim.nix
`-- config/
    `-- nvim/
```

## Установка на новую машину

Шаги рассчитаны на свежую NixOS или установленную NixOS-систему с доступом к
интернету.

### 1. Проверить flakes

```bash
sudo nix --extra-experimental-features "nix-command flakes" --version
```

Если команда отработала, можно использовать команды ниже.

### 2. Склонировать репозиторий

В текущем конфиге Neovim подключается через symlink на
`/home/drksiden/nixos-dotfiles/config/nvim`, поэтому самый простой вариант:

```bash
cd /home/drksiden
git clone <your-github-repo-url> nixos-dotfiles
cd nixos-dotfiles
```

Если репозиторий будет лежать в другом месте, перед сборкой измени путь в
`modules/home/nvim.nix`.

### 3. Сгенерировать hardware config

На новой машине нужно заменить `hosts/nixos/hardware-configuration.nix` на файл,
сгенерированный именно для ее железа:

```bash
sudo nixos-generate-config --show-hardware-config > hosts/nixos/hardware-configuration.nix
```

Перед применением проверь диски, файловые системы, GPU-опции и boot loader.

### 4. Настроить значения под машину

Перед первым `switch` проверь:

| Файл | Что менять |
| --- | --- |
| `flake.nix` | имя flake output, архитектуру, пользователя Home Manager |
| `hosts/nixos/configuration.nix` | `networking.hostName`, timezone, boot loader |
| `modules/system/users.nix` | имя пользователя, shell, группы, user packages |
| `home.nix` | `home.username`, `home.homeDirectory`, imports |
| `modules/home/git.nix` | имя и email для Git |
| `modules/home/nvim.nix` | путь к репозиторию, если он отличается |

Если ставишь систему для того же пользователя `drksiden` и в тот же путь, можно
оставить значения как есть.

### 5. Сначала собрать

```bash
sudo nixos-rebuild build --flake .#nixos
```

Если сборка прошла успешно, применить конфигурацию:

```bash
sudo nixos-rebuild switch --flake .#nixos
```

После первого успешного применения лучше перезагрузиться:

```bash
sudo reboot
```

## Ежедневные команды

```bash
# Применить системный конфиг и Home Manager
sudo nixos-rebuild switch --flake .#nixos

# Протестировать поколение без установки по умолчанию
sudo nixos-rebuild test --flake .#nixos

# Только собрать
sudo nixos-rebuild build --flake .#nixos

# Обновить flake inputs
nix flake update

# Посмотреть outputs flake
nix flake show
```

## Пакеты

Системные пакеты:

- редакторы и CLI: `vim`, `neovim`, `ripgrep`, `fd`, `lazygit`, `bottom`,
  `htop`;
- разработка: `git`, `nodejs`, `gcc`, `gnumake`, `nil`, `nixpkgs-fmt`;
- Wayland/desktop: `ghostty`, `alacritty`, `wmenu`, `wl-clipboard`, `grim`,
  `slurp`, `swaybg`;
- приложения: `spotify`, `discord`, `telegram-desktop`, `vscode`;
- файлы: `nautilus`, `gvfs`, `sushi`;
- шрифты: JetBrainsMono Nerd Font.

Через Home Manager включены:

- `direnv` и `nix-direnv`;
- LSP/tools: `gopls`, `rust-analyzer`, `typescript-language-server`, `prettier`;
- интеграции Fish для `fzf`, Starship и direnv.

## Neovim

`modules/home/nvim.nix` линкует `config/nvim` из этого репозитория в
`~/.config/nvim`. Поэтому конфиг редактора редактируется прямо в репозитории и
нормально версионируется через Git.

Конфиг основан на LazyVim. Локальные настройки и плагины лежат в:

```text
config/nvim/lua/
```

## Важные заметки

- `nixpkgs.config.allowUnfree = true` включен в `modules/system/nix.nix`.
- Cachix для Noctalia добавлен в `modules/system/nix.nix`.
- SSH включен на порту `22`; password authentication включен, root login
  отключен.
- Раскладки Mango: `us,ru`, переключение через `Ctrl + Alt`.
- `system.stateVersion` и `home.stateVersion` выставлены в `26.05`; после
  установки их не стоит менять без причины.
