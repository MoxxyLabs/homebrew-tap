class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "llama.cpp"

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.21/turnq-v0.1.0-alpha.21-aarch64-apple-darwin.tar.gz"
      sha256 "d4aa381e4b9abc9457b3ee976d2c7f37a05629a1f3e93f723c814ed281b776d1"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.21/turnq-v0.1.0-alpha.21-x86_64-apple-darwin.tar.gz"
      sha256 "d62d6536eb1ddf02af2ff3506f9cfc8fa4fb7b480081578a14c57006e4398374"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.21/turnq-v0.1.0-alpha.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "799ff2ec1a39c2d0e33b39e68e38647284a8625e0a052bdc00edc0361fde68d6"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.21/turnq-v0.1.0-alpha.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d11cee1cfbb4a03c2382a8e8a949872b24c02a7a15a49d0a5dc1adf251051b82"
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
