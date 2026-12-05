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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.20/turnq-v0.1.0-alpha.20-aarch64-apple-darwin.tar.gz"
      sha256 "dcaecf69ba1683299c767ddf259de95ebe6b5b7bef02064a4e899b79881e7eb1"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.20/turnq-v0.1.0-alpha.20-x86_64-apple-darwin.tar.gz"
      sha256 "e08ac08bafe704abe54360e99f3e94f5304e1f65f458dc43f7587082e14a0421"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.20/turnq-v0.1.0-alpha.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7aa65a4a1a5072536584324ee425bede4f663106e39847c1248ec484e3f4e572"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.20/turnq-v0.1.0-alpha.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8578153da0c96f20496b5a821b8bddd28ff36bf35389a08439e6329a38be3b50"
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
