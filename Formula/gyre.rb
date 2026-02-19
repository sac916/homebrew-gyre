class Gyre < Formula
  desc "Ambient AI OS — run a persistent tribe of AI agents on your machine"
  homepage "https://getgyre.com"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sac916/gyre-rust/releases/download/v0.1.0/gyre-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA256_AARCH64"
    end
    on_intel do
      url "https://github.com/sac916/gyre-rust/releases/download/v0.1.0/gyre-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X86_64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sac916/gyre-rust/releases/download/v0.1.0/gyre-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_ARM64"
    end
    on_intel do
      url "https://github.com/sac916/gyre-rust/releases/download/v0.1.0/gyre-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_X86_64"
    end
  end

  def install
    bin.install "gyre"
  end

  test do
    assert_match "gyre", shell_output("#{bin}/gyre --version")
  end
end
