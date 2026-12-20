# homebrew-tap

Homebrew tap for [qrcheck](https://github.com/slawekradzyminski/qrcheck) by [VividQR](https://www.vividqr.app/qr-code-stopped-working).

## Install

```sh
brew install slawekradzyminski/tap/qrcheck
```

Optional: `brew install poppler ffmpeg` for extra input support.

## How it works

`update.py` (Python 3 stdlib only) fetches the latest stable qrcheck release, verifies the `SHA256SUMS` hashes against the release API asset digests, and writes `Formula/qrcheck.rb`. A GitHub Actions workflow runs it every 6 hours (and on demand) and commits only if the formula changed.
