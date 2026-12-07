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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.34/turnq-v0.1.0-alpha.34-aarch64-apple-darwin.tar.gz"
      sha256 "44f6261c96f0aab819d6d6a36fd87f8f862ef2cdb183175cc1763017e279d99b"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.34/turnq-v0.1.0-alpha.34-x86_64-apple-darwin.tar.gz"
      sha256 "7f91c84d8705244a643e5ea649e43f916cd3d9e91190e950232d46634edaac21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.34/turnq-v0.1.0-alpha.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84ff3a27c509429a5ed3172630a27f15afceb5141e8adb2c9c6d9caab14039aa"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.34/turnq-v0.1.0-alpha.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "509d3df2d35284d618f01fa6abb3f96dd440ed329c48ed483c86671cd261d1eb"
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
