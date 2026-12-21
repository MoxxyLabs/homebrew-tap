class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "llama.cpp"
  depends_on "rtk"

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.75/turnq-v0.1.0-alpha.75-aarch64-apple-darwin.tar.gz"
      sha256 "bdc74f746e1cef0f693d10c55f257cc53922948278f32458850ef92c004eaab3"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.75/turnq-v0.1.0-alpha.75-x86_64-apple-darwin.tar.gz"
      sha256 "b4e9e89a0a51df96010971b1c53ee710467fcb87ef3efafded03693661d9feb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.75/turnq-v0.1.0-alpha.75-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a491f5ca4f2c244db97e7c7c74a442ee0644b521435266f807128240d2b8c5aa"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.75/turnq-v0.1.0-alpha.75-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9efb52757a439d43a4c2b0446986823e4afa469a42fc68eab6d73b5f9495de31"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/turnq-cli")
    else
      bin.install "turnq"
    end
  end

  test do
    assert_match "turnq", shell_output("#{bin}/turnq --version")
  end
end
