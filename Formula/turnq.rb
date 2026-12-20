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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.72/turnq-v0.1.0-alpha.72-aarch64-apple-darwin.tar.gz"
      sha256 "883c95a43c328c3fa8692bbe615baf46d7d1788df857c4848c0efd40f8856a03"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.72/turnq-v0.1.0-alpha.72-x86_64-apple-darwin.tar.gz"
      sha256 "1ee0033800435e10dfb974da6ff7d796acbe8030900c2edd987db48fdb84c1fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.72/turnq-v0.1.0-alpha.72-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13cdc2c5f4f6033c9b2c73a05b26978822559c9b79b2d90a8090bd6d944a2013"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.72/turnq-v0.1.0-alpha.72-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3a6b9a8c72a5457009bfb758e662916b4ec4c43f88cab1b6867334fa7114ca2"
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
