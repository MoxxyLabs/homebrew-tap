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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.40/turnq-v0.1.0-alpha.40-aarch64-apple-darwin.tar.gz"
      sha256 "bb9038ad711a4a7c676c1545b92809aaef763c2ff9d832a7a94d6bb272a8c0cb"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.40/turnq-v0.1.0-alpha.40-x86_64-apple-darwin.tar.gz"
      sha256 "85eec9f13e365e8e17874f58cdf6b405684015f7900ea079a8957a9d6a183f6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.40/turnq-v0.1.0-alpha.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eaba7d0974878908a3f4bda102c991446d53d4acad0a7c2543b41eaa3ffd9bd7"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.40/turnq-v0.1.0-alpha.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffc7aa50289491e95e4128d3bd7d07c34f17c9bc174c2106fc216172da56d5e4"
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
