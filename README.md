# homebrew-tytools

A [Homebrew](https://brew.sh) tap that installs `tycmd`, the command-line
tool from [TyTools](https://koromix.dev/tytools) for managing Teensy
boards.

Only `tycmd` is installed. `TyCommander` and `TyUploader` (the GUI apps
from the upstream DMG) are intentionally skipped.

## Install

```sh
brew install dotfox/tytools/tycmd
```

Or tap first, then install:

```sh
brew tap dotfox/tytools
brew install tycmd
```

## Usage

```sh
tycmd --version
tycmd list
tycmd upload firmware.hex
```

See `tycmd help` for the full command reference.

## Apple Silicon

`tycmd` ships as an `x86_64` binary, so it runs under Rosetta 2 on
Apple Silicon. If Rosetta isn't installed yet:

```sh
softwareupdate --install-rosetta --agree-to-license
```

## Uninstall

```sh
brew uninstall tycmd
brew untap dotfox/tytools
```

## Upstream

- Project: https://koromix.dev/tytools
- Releases: https://github.com/Koromix/tytools/releases
- License: [The Unlicense](https://unlicense.org/)

## Maintenance notes

### Signing audit exemption

`audit_exceptions/signing_audit_skiplist.json` exempts the `tycmd`
cask from the codesign/notarization check that `brew audit --cask
--new --signing` runs, because upstream ships an unsigned binary in
`tytools_X.Y.Z_osx.dmg`. Note: for a third-party tap, `brew audit`
skips the signing check automatically unless `--signing` is explicitly
passed, so this file is precautionary rather than strictly required
today — it documents our intent and keeps the audit clean if anyone
runs it with `--signing`. Remove the entry (or the whole file) once
upstream starts code-signing — you can check with:

```sh
codesign -dv --verbose=4 /path/to/tycmd 2>&1 | head
```

Do not add any other files to `audit_exceptions/` — Homebrew reads
*every* file in that directory as JSON (see
`Tap#read_formula_list_directory`), so non-JSON files trigger
`brew audit` warnings.
