# MikeshCZ Homebrew-tap

This is a 3<sup>rd</sup> party tap for [Homebrew](https://brew.sh/).

## Installation and usage

In order to use this tap, you need to install Homebrew.

Then, add this tap to your Homebrew installation:

```bash
brew tap MikeshCZ/tap
```

> **Note:** After adding a 3rd party tap, Homebrew may require you to trust it before installing any packages:
> ```bash
> brew trust MikeshCZ/tap
> ```

---

## Available packages

### [claude-cli](https://github.com/MikeshCZ/claude-cli)

A CLI application for communicating with the Anthropic Claude API.

```bash
brew install claude-cli
```

### [Pavouk](https://github.com/MikeshCZ/Pavouk)

A text-based web browser for the terminal. Supports macOS and Linux (glibc 2.35 or newer), both ARM and x86_64.

```bash
brew install pavouk
```

### [Term Hold'em](https://github.com/MikeshCZ/Term-Holdem)

A no-limit Texas Hold'em game for the terminal, played against computer opponents. Supports macOS and Linux (glibc 2.34 or newer), both ARM and x86_64.

```bash
brew install term-holdem
```

### [Archive Quick Look](https://github.com/MikeshCZ/ArchiveQuickLook)

A macOS QuickLook extension that enables quick preview of archive file contents directly in Finder.

```bash
brew install --cask archive-quick-look
```

After installation, open the **Archive Quick Look** app once to activate the QuickLook extension system-wide.
