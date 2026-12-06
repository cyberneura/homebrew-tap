# homebrew-tap

Homebrew tap for Cyberneura tools.

## Formulae

### killdeer

macOS process monitor and Chrome helper cleaner.

```shell
brew install cyberneura/tap/killdeer
```

### taskshoot

Taskshoot task operations CLI (AI-agent friendly).

```shell
brew install cyberneura/tap/taskshoot
```

### piigrep

Find personal information (emails, phone numbers, My Numbers, card numbers, and with `--fm` names and addresses) in files, on-device.

```shell
brew install cyberneura/tap/piigrep
# or, on macOS, the cask
brew install --cask cyberneura/tap/piigrep
```

## Casks

### Kayoiji

Japanese input method that types Japanese and English without switching modes (macOS, Apple silicon).
It is installed in /Library/Input Methods, so Homebrew asks for an administrator password.
After installing, add Kayoiji in System Settings > Keyboard > Input Sources.

```shell
brew install --cask cyberneura/tap/kayoiji
```

### Flintkey

Keyboard launcher whose settings live in files (macOS).

```shell
brew install --cask cyberneura/tap/flintkey
```

### Stashling

Clipboard history in the menu bar; ⌥⌘V opens it and a click pastes into the app you were using (macOS).

```shell
brew install --cask cyberneura/tap/stashling
```

### Mullion

Frameless browser window for leaving a page playing (macOS).

```shell
brew install --cask cyberneura/tap/mullion
```

### Queryfolio

Multi-purpose SQL GUI client (macOS).

```shell
brew install --cask cyberneura/tap/queryfolio
```

### FlashCap

Screenshot capture and annotation app (macOS).

```shell
brew install --cask cyberneura/tap/flashcap
```

### Astragal

Lightweight terminal with a menu bar drop-down (macOS).

```shell
brew install --cask cyberneura/tap/astragal
```

### Killdeer

Finds runaway CPU processes and disconnected Chrome helpers, from the menu bar.
Installs the `killdeer` command line tool alongside the app (macOS).

```shell
brew install --cask cyberneura/tap/killdeer
```

### Octetly

LAN scanner that lists the hosts on the network (macOS).

```shell
brew install --cask cyberneura/tap/octetly
```

### ArcVault

Mac archiver that produces zip files without garbled names on Windows.

```shell
brew install --cask cyberneura/tap/arcvault
```

Note: ArcVault lives under the `ytyng` GitHub account, not `cyberneura`. A cask
only points at a download URL, so the tap owner and the release owner do not
have to match — but this tap still owns the cask: version bumps, checksums and
any change of download location have to be applied here, and they will not
follow an upstream release automatically.

### Vocelo

Menu bar push-to-talk dictation that types into the focused app (macOS).

```shell
brew install --cask cyberneura/tap/vocelo
```

### AmbientBGM Menubar

Menu bar player for [ambientbgm.com](https://ambientbgm.com) (macOS).

```shell
brew install --cask cyberneura/tap/ambientbgm-menubar
```

### parun

Runs shell commands in parallel, each in its own pane of the terminal.

```shell
brew install --cask cyberneura/tap/parun
```

### askdown

Asks a person the questions written in a Markdown file, in a desktop window; for AI
agents that need a human answer (macOS).

```shell
brew install --cask cyberneura/tap/askdown
```

### Midstile

Window halves, maximize, tiling and off-screen window rescue, from the menu bar and
global shortcuts. Needs the Accessibility permission (macOS).

```shell
brew install --cask cyberneura/tap/midstile
```
