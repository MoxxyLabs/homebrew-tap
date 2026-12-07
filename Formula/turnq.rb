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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.43/turnq-v0.1.0-alpha.43-aarch64-apple-darwin.tar.gz"
      sha256 "f91ad84d628bd1ed014aacc540913a773dfd76a4e29e8aab515b74b64613be1c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.43/turnq-v0.1.0-alpha.43-x86_64-apple-darwin.tar.gz"
      sha256 "cee95da71bc5ccf3a1e76d5fafc6e22c6bf271518600541a1437bc3ce917d9ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.43/turnq-v0.1.0-alpha.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3543bbf413f620ff67bca9195fd673db2c315a81a8ecc1a3dcaa40a1034dfeba"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.43/turnq-v0.1.0-alpha.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "127140599d368a9c3d4e63c028446cfb5521a48ea5c378ccf614af439583c4a1"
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
