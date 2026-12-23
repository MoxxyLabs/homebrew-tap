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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.80/turnq-v0.1.0-alpha.80-aarch64-apple-darwin.tar.gz"
      sha256 "429cd4b0768e7917e079c0f7b72cc3c959e72723b51dd5901d78cd0ed46e08b3"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.80/turnq-v0.1.0-alpha.80-x86_64-apple-darwin.tar.gz"
      sha256 "a4c8710b5259c508279c5a462e685cde1907016664b30f697c82c6250d15c4d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.80/turnq-v0.1.0-alpha.80-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cff5d979b3d6c343b4ea38a38cedc9005ff56eae265bbd23b16690cb5969abd4"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.80/turnq-v0.1.0-alpha.80-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b56a8e8279a5afb467f26a8caca471220fd356ed823f5cc6f27ae6000261fa8"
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
