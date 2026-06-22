# Steady — Homebrew tap

This folder is the source for **`AlexW-F/homebrew-steady`**, a personal
[Homebrew tap](https://docs.brew.sh/Taps) that will let people install Steady with:

```sh
brew install --cask AlexW-F/steady/steady
```

The published tap is **[`AlexW-F/homebrew-steady`](https://github.com/AlexW-F/homebrew-steady)**;
this folder is the source of truth for the cask. Below is how it was set up and how to maintain it.

## Why a personal tap (not the official cask repo)?

The official `homebrew-cask` repo has a notability gate that is stricter for
self-submissions (the repo owner submitting their own app): **90 forks / 90 watchers /
225 stars**. A new project won't clear that. A personal tap has no such gate, works
today, and you can graduate to the official repo later once Steady has traction.

## One-time setup

1. **Create the tap repo** — it must be named `homebrew-steady`:
   ```sh
   gh repo create AlexW-F/homebrew-steady --public -d "Homebrew tap for Steady"
   ```
2. **Copy this folder's contents into it and push.** The cask must stay at
   `Casks/steady.rb` (it already is here):
   ```sh
   cp -R packaging/homebrew-tap/. /path/to/homebrew-steady/
   cd /path/to/homebrew-steady
   git add . && git commit -m "Add steady cask" && git push
   ```

## Cut the release the cask points at

The cask downloads `Steady.app.zip` from a tagged GitHub release. For each version:

```sh
./build.sh                                   # produces Steady.app
ditto -c -k --keepParent Steady.app Steady.app.zip
gh release create v1.0 Steady.app.zip -t "Steady 1.0" -n "Motion-comfort overlay for macOS."
```

Keep the cask's `version` in sync with the tag (the tag is `v1.0`, the cask says `1.0`).

## Verify

```sh
brew tap AlexW-F/steady
brew install --cask steady
brew uninstall --zap --cask steady   # --zap also removes saved settings
```

## Updating the checksum

The cask **pins** the release's `sha256`. When you cut a new version, recompute it and
update the `sha256` line in `Casks/steady.rb`:

```sh
shasum -a 256 Steady.app.zip
# -> sha256 "<paste the hash here>"
```

## Main README

The project README's **Download** section already points users at:

```sh
brew install --cask AlexW-F/steady/steady
```

## Note on Gatekeeper

Homebrew quarantines downloads by default, so because `Steady.app` is only ad-hoc
signed, `brew install --cask` users still hit the first-open Gatekeeper prompt (same
as the manual download). Notarising the app removes that. Until then, users can
right-click → Open, or `brew install --cask --no-quarantine steady`.
