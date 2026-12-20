class Qrcheck < Formula
  desc "Scan QR codes in images, PDFs and videos before you print or publish"
  homepage "https://www.vividqr.app/qr-code-stopped-working"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.0/qrcheck-aarch64-apple-darwin.tar.gz"
      sha256 "fe31030f1e2a0bb262d30f99b1a81d326160aede13d4459ed63e90ad2cdcd6ea"
    end
    on_intel do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.0/qrcheck-x86_64-apple-darwin.tar.gz"
      sha256 "9789a4fe92ceb96009d2d96072e84b662c75f0ebc749087f898e7ac4e76de388"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.0/qrcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c50218ee3117f5bcc31e821f7fc9daffa9d20eeac09b1658341a1b89657e733"
    end
    on_intel do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.0/qrcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "75bdc87c61828690800b1a7bd27ca38fd091de3c3e4e923ddf59345643d9d198"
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
