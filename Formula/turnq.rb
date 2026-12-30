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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.83/turnq-v0.1.0-alpha.83-aarch64-apple-darwin.tar.gz"
      sha256 "e03ea7a50e207e013c1dbbdcb8dd125204d7ed09eabb26c3db870804dbdbe97e"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.83/turnq-v0.1.0-alpha.83-x86_64-apple-darwin.tar.gz"
      sha256 "74a4aa9f427f70439e20c3ea2c99a02e11fa685576b86a0ea2576d009dc6da74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.83/turnq-v0.1.0-alpha.83-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f1bb8e6fcc125e467563136cf71a63baaeb8e14ace6a68c1123bae5b32712f3"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.83/turnq-v0.1.0-alpha.83-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaa3c0ed3345c2e189d3fefd50a8dacabf4008c10d81f280b94379c85edf8f87"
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
