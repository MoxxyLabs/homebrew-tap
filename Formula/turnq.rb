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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.41/turnq-v0.1.0-alpha.41-aarch64-apple-darwin.tar.gz"
      sha256 "5a037ddaf3dc42c1eb0d6a8b6a0926b31a5cdda85e3fc7d6b43b06c3f5fcd4e1"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.41/turnq-v0.1.0-alpha.41-x86_64-apple-darwin.tar.gz"
      sha256 "82fafbb7076c2397cd0d8126aae799e38439825095779170b0a9ef7d10dac5be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.41/turnq-v0.1.0-alpha.41-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22a3e5cf526b92d59b8227fe7bb4c1228dd8a933e301b3a852dc080e5139fa5a"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.41/turnq-v0.1.0-alpha.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11054bd7ef1a9841cf841cd100d7b8a18e1c092bfaa9747fb302ef9f9c67e01c"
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
