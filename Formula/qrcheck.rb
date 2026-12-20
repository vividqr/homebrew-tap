class Qrcheck < Formula
  desc "Scan QR codes in images, PDFs and videos before you print or publish"
  homepage "https://www.vividqr.app/qr-code-stopped-working"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.1/qrcheck-aarch64-apple-darwin.tar.gz"
      sha256 "695d950142a6302bd88860bef20d66e327dc4d6e2973a8898874926521828c0e"
    end
    on_intel do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.1/qrcheck-x86_64-apple-darwin.tar.gz"
      sha256 "7c47bb985d5058a89667322091b0ffa006dbe81eac7fd424437dc432247a1bfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.1/qrcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ad406b2db263803b78d5436e5e5d753fca7432d2fa595444d280b840b33fcaf"
    end
    on_intel do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.1/qrcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24ae7cac254843f1acf4ec706f25b2f3701c17beb49e4f90c0d0b0b28f99faeb"
    end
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
    assert_match version.to_s, shell_output("#{bin}/qrcheck --version")
  end
end
