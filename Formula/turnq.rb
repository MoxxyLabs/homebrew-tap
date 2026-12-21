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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.77/turnq-v0.1.0-alpha.77-aarch64-apple-darwin.tar.gz"
      sha256 "13c40f5ed22b0cc32d70a35a9d5ff5dbf80fb12cd6f3909cc94e0f18afb67e0b"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.77/turnq-v0.1.0-alpha.77-x86_64-apple-darwin.tar.gz"
      sha256 "7a14a2060e472db6903c858fb3f74dfc2c2b037902d6483f0aa3a9681533e9f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.77/turnq-v0.1.0-alpha.77-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97a6f1df1a44b0b8ed17a144f8fec4bb1d7bb1a0924c6fa232883c4314c71d3e"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.77/turnq-v0.1.0-alpha.77-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e29cc528e59032f00ca3d438416be591ba55c875758a1a44724e9abb53dd10b6"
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
