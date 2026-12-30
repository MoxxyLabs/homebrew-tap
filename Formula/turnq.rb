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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.84/turnq-v0.1.0-alpha.84-aarch64-apple-darwin.tar.gz"
      sha256 "6ec7ccf078d20bbcbba3ce358a2582d39e4f5f988fe79b16ab57a4730338329f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.84/turnq-v0.1.0-alpha.84-x86_64-apple-darwin.tar.gz"
      sha256 "3cc945f8b62f4906859a4ed716d617c2bb7ffeed1ec3500c41eb72231d9340e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.84/turnq-v0.1.0-alpha.84-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f6c0979f1760305e8def4120c4013063982d241a1282974c07fd3f7d488cdf1c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.84/turnq-v0.1.0-alpha.84-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f0e6b24cbae152551292c746189548ce858901fbb1931b5a406f500896d3eaa"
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
