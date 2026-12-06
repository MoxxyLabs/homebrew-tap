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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.26/turnq-v0.1.0-alpha.26-aarch64-apple-darwin.tar.gz"
      sha256 "c0b2a34654c1e04aff67de0207701aa7b932ecc26ef68ed6fb56eb6f1e198574"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.26/turnq-v0.1.0-alpha.26-x86_64-apple-darwin.tar.gz"
      sha256 "f1f5e05b6e89fe0dacb9830baf2e64844ac00686ae68aaaabf6634605ac3fe72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.26/turnq-v0.1.0-alpha.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d639c179bef8873c6da9d909ece7d188df95a1debe7d1dd7d6d3c396430a6906"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.26/turnq-v0.1.0-alpha.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92105e5aaa6bd8991176420cdffb3f0ae37f01f1adc7fc2a5be97414a9254f77"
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
