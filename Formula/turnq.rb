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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.62/turnq-v0.1.0-alpha.62-aarch64-apple-darwin.tar.gz"
      sha256 "1e3af3aa8f2302851f89591c556576ad3d5a7039ae785e46c20a310e3b5f1361"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.62/turnq-v0.1.0-alpha.62-x86_64-apple-darwin.tar.gz"
      sha256 "a8da74c9308ff748c26430dfb105f348d4b4e18faf9a80115ce08379304c37a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.62/turnq-v0.1.0-alpha.62-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ccb7b9ad6bc8b8290f6a08c11314f4828673b3ec66e55c22dd6c37e39b134fbb"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.62/turnq-v0.1.0-alpha.62-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d720d7bca2c1412307eb729f0a2177149c8767a023eb515b7897f9d0b927ee3"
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
