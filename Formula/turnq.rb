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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.49/turnq-v0.1.0-alpha.49-aarch64-apple-darwin.tar.gz"
      sha256 "910031efadb79dcbce3735be9da1894eb8dfd1a6ca58e52f0faf46377bc79c06"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.49/turnq-v0.1.0-alpha.49-x86_64-apple-darwin.tar.gz"
      sha256 "6f49cbe7229086d6fd56fd89e4a1fb163a1ffa9065e44d9047136ed68b38919c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.49/turnq-v0.1.0-alpha.49-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8597462da5f57a0812be1f868d757aeefa7635e683495bd014b16573303130b"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.49/turnq-v0.1.0-alpha.49-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dae566357f1e60d29dd5c36ea3f338d08acf5f670a44053e9f3a1c6053caee8b"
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
