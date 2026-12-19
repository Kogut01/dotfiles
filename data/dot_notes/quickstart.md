# 🍎 macOS
1. `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`
2. `eval "$(/opt/homebrew/bin/brew shellenv)"`
3. `brew install dotbot`
4. Sklonuj repo z dotfiles.
5. Przejdź do katalogu `dotfiles/src`.
6. `dotbot -c dotbot.common.yml dotbot.macos.yml`
7. `install -m 600 dot_zsh/conf/30-secrets.zsh.example dot_zsh/conf/30-secrets.zsh` i wpisz w nim tokeny.
8. Rex: zainstaluj aplikację ze strony [superlogical.com/rex/download](https://www.superlogical.com/rex/download), w Settings > General > Client Info włącz Remote Control, potem w terminalu Rexa uruchom `~/.config/rex/setup.sh`.
9. Rex, ręcznie w Settings: Terminal > Permissions > Clipboard read access na Ask.

# 🐧 Debian
1. `sudo apt update`
2. `sudo apt install -y build-essential procps curl file git`
3. `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`
4. `eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"`
5. `brew install dotbot`
6. Sklonuj repo z dotfiles.
7. Przejdź do katalogu `dotfiles/src`.
8. `dotbot -c dotbot.common.yml dotbot.debian.yml` (instaluje też polskie locale i Rex Server).
9. `install -m 600 dot_zsh/conf/30-secrets.zsh.example dot_zsh/conf/30-secrets.zsh` i wpisz w nim tokeny.
10. Na Macu w Rexie wybierz Add Remote Host… i wpisz `ssh://użytkownik@adres-vm`.

# 💡 Dobrze wiedzieć
- Istniejące pliki w miejscu linków dotbot zapisuje obok jako `*.dotbot-backup.<data>`.
- Lokalny `~/.claude/settings.json` przy pierwszym uruchomieniu trafia do `src/dot_claude/` (poza gitem) i dostaje link.
- `dot` aktualizuje wszystko naraz: pobiera zmiany z repo, uruchamia dotbota i aktualizuje paczki brew.
