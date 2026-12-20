class Qrcheck < Formula
  desc "Scan QR codes in images, PDFs and videos before you print or publish"
  homepage "https://www.vividqr.app/qr-code-stopped-working"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.2/qrcheck-aarch64-apple-darwin.tar.gz"
      sha256 "1174b9e7516c47e78879723175d6f76d9c4932c72ee7e2104c7f0c4dd9460ac0"
    end
    on_intel do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.2/qrcheck-x86_64-apple-darwin.tar.gz"
      sha256 "256622d7777f4b9e20f8aff5c89a64662d0f34656229bbe1b2f6712591d8f266"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.2/qrcheck-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "997ea687d4aae1eec3ab8fbbfb03f49fc018bac203ce7dc795bee80c1b84a5b8"
    end
    on_intel do
      url "https://github.com/vividqr/qrcheck/releases/download/v0.1.2/qrcheck-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "774413ffc59962e50fc1d2659b2b285394cd81821bc418ea3321a2c91714921b"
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
