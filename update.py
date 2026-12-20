#!/usr/bin/env python3
"""Generate Formula/qrcheck.rb from the latest stable qrcheck GitHub release."""
import json
import re
import sys
import urllib.request
from pathlib import Path

REPO = "vividqr/qrcheck"
API = f"https://api.github.com/repos/{REPO}/releases/latest"
TARGETS = {
    "x86_64-apple-darwin": "intel_macos",
    "aarch64-apple-darwin": "arm_macos",
    "x86_64-unknown-linux-gnu": "intel_linux",
    "aarch64-unknown-linux-gnu": "arm_linux",
}
SHA_RE = re.compile(r"^[0-9a-f]{64}$")


def fetch(url):
    req = urllib.request.Request(url, headers={"User-Agent": "homebrew-tap-updater"})
    with urllib.request.urlopen(req, timeout=60) as resp:
        return resp.read()


def main():
    release = json.loads(fetch(API))
    if release.get("draft") or release.get("prerelease"):
        sys.exit("latest release is not stable")
    tag = release.get("tag_name", "")
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        sys.exit(f"invalid tag: {tag!r}")
    version = tag[1:]

    # Use the first sentence from the release metadata, limited to plain Ruby-safe text.
    desc = "Scan QR codes in images, PDFs and videos before you print or publish"
    if version != "0.1.0":
        metadata = json.loads(fetch(f"https://raw.githubusercontent.com/{REPO}/{tag}/npm/package.json"))
        candidate = metadata["description"].split(". ", 1)[0].rstrip(".")
        if re.fullmatch(r"[a-zA-Z0-9 ,_-]{1,80}", candidate):
            desc = candidate

    assets = {a["name"]: a for a in release.get("assets", [])}
    if "SHA256SUMS" not in assets:
        sys.exit("SHA256SUMS asset missing")

    sums = {}
    for line in fetch(assets["SHA256SUMS"]["browser_download_url"]).decode().splitlines():
        parts = line.split()
        if len(parts) == 2:
            sums[parts[1].lstrip("*")] = parts[0].lower()

    hashes = {}
    for target in TARGETS:
        name = f"qrcheck-{target}.tar.gz"
        asset = assets.get(name)
        if not asset:
            sys.exit(f"asset missing: {name}")
        digest = (asset.get("digest") or "")
        if not digest.startswith("sha256:"):
            sys.exit(f"no sha256 digest in API for {name}")
        api_sha = digest[len("sha256:"):].lower()
        file_sha = sums.get(name)
        if not file_sha or not SHA_RE.match(file_sha) or not SHA_RE.match(api_sha):
            sys.exit(f"invalid or missing hash for {name}")
        if api_sha != file_sha:
            sys.exit(f"hash mismatch for {name}: API {api_sha} != SHA256SUMS {file_sha}")
        hashes[target] = (asset["browser_download_url"], api_sha)

    def block(target):
        url, sha = hashes[target]
        return f'      url "{url}"\n      sha256 "{sha}"\n'

    formula = f'''class Qrcheck < Formula
  desc "{desc}"
  homepage "https://www.vividqr.app/qr-code-stopped-working"
  version "{version}"
  license "MIT"

  on_macos do
    on_arm do
{block("aarch64-apple-darwin")}    end
    on_intel do
{block("x86_64-apple-darwin")}    end
  end

  on_linux do
    on_arm do
{block("aarch64-unknown-linux-gnu")}    end
    on_intel do
{block("x86_64-unknown-linux-gnu")}    end
  end

  def install
    bin.install "qrcheck"
    prefix.install "LICENSE"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      Optional dependencies for extra input support:
        brew install poppler ffmpeg
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/qrcheck --version")
  end
end
'''
    out = Path(__file__).resolve().parent / "Formula" / "qrcheck.rb"
    out.parent.mkdir(exist_ok=True)
    out.write_text(formula)
    readme = out.parents[1] / "README.md"
    text, count = re.subn(r"(?m)^\*\*[^\n]*\*\*$", f"**{desc}.**", readme.read_text(), count=1)
    if count != 1:
        sys.exit("Missing Homebrew README introduction")
    readme.write_text(text)
    print(f"wrote {out} for {tag}")


if __name__ == "__main__":
    main()
