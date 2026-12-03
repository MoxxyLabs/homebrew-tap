class Turnq < Formula
  desc "Terminal for local and cloud LLMs with LoRA routing, evals, and foundry"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.5/turnq-v0.1.0-alpha.5-aarch64-apple-darwin.tar.gz"
      sha256 "8dcb0789f6a4654de24fa3444d5d2c74f7aba268663a8327574860c78c3786e6"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.5/turnq-v0.1.0-alpha.5-x86_64-apple-darwin.tar.gz"
      sha256 "973e01c0094707b73ebf916639a36f7a75832bfdf392df2a8222e63c65568600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.5/turnq-v0.1.0-alpha.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4150978b4d8b4d34105f8342f1fd6dbd3267d080de2051d64bf5affd41663822"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.5/turnq-v0.1.0-alpha.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d1f2570d85d5796630490252de6580343339feb287990cbbf439debb8b20733"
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
