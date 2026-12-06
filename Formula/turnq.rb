class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "llama.cpp"

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.24/turnq-v0.1.0-alpha.24-aarch64-apple-darwin.tar.gz"
      sha256 "38a4e62a41b7d5ca6b0e740982156b13e246aede2e87e888f54e3368410abf97"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.24/turnq-v0.1.0-alpha.24-x86_64-apple-darwin.tar.gz"
      sha256 "8c6ebf70dac0a19ad40f2cb4f6ba34c3656af5b138751d46a4d2e4e1d52b8f62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.24/turnq-v0.1.0-alpha.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bc8dc6f9b9d95a2942459854a0a93cda00b150a3b49a0cb6d0b4f62c62ea9e8"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.24/turnq-v0.1.0-alpha.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "876d789923ec2963c7eaabb5b294f1752a6b8cb5c5b467e383fa16139bd31426"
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
