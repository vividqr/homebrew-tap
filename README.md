# qrcheck for Homebrew

Homebrew tap for [qrcheck](https://github.com/vividqr/qrcheck) by [VividQR](https://www.vividqr.app/qr-code-stopped-working).

**Scan QR codes in images, PDFs and videos before you print or publish.**

## Install

```sh
brew install vividqr/tap/qrcheck
```

Images work immediately. Run `brew install poppler ffmpeg` for PDFs and videos.

## Example

```sh
qrcheck poster.png
qrcheck flyer.pdf
```

![qrcheck demo](https://raw.githubusercontent.com/vividqr/qrcheck/main/docs/demo.gif)

## Warnings and offline use

Look for low contrast, tight margins and repeated URLs. Scans stay local. Add `--check-links` only for trusted files to visit the destinations.

## More

- [Free VividQR photo checker](https://www.vividqr.app/qr-code-stopped-working)
- [CLI manual and documentation](https://github.com/vividqr/qrcheck#readme)
- [Other distribution channels](https://github.com/vividqr/qrcheck#install) for qrcheck

## How it works

`update.py` (Python 3 stdlib only) fetches the latest stable qrcheck release, verifies the `SHA256SUMS` hashes against the release API asset digests, and writes `Formula/qrcheck.rb`. A GitHub Actions workflow runs it every 6 hours (and on demand) and commits only if the formula changed.
