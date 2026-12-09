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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.61/turnq-v0.1.0-alpha.61-aarch64-apple-darwin.tar.gz"
      sha256 "a5ff178875ed82da639e6b35941cac58d678cc286483e3b8d91576a0feb4c293"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.61/turnq-v0.1.0-alpha.61-x86_64-apple-darwin.tar.gz"
      sha256 "aecab9ca7a7f8b372f3d636453111d6f0d7010e27e663e09ebea5e66472410ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.61/turnq-v0.1.0-alpha.61-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a38dfe621868f6dce90933f1631b49457211731c924063bd3f82b3861ec4589"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.61/turnq-v0.1.0-alpha.61-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "180330051112485eb889c26927e0bc732aaaf6a3ef3280ff695d6ebb5331cf56"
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
