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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.63/turnq-v0.1.0-alpha.63-aarch64-apple-darwin.tar.gz"
      sha256 "602ab8d566a9919b80ac00ba044efdb4cdeee3949da6de8be0aec7d310e89c7b"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.63/turnq-v0.1.0-alpha.63-x86_64-apple-darwin.tar.gz"
      sha256 "681a35f8dee2b9e3c543431822d9ca5188bd422bbfe4b32e8d1411b0f53ea6fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.63/turnq-v0.1.0-alpha.63-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e76203c1124ba7b772a55474872d39c388e794ef10e297765c8e84a40855c6f4"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.63/turnq-v0.1.0-alpha.63-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e67cfd230b192ae4d52444cf31600486cfe2dbe0919380c65fc9088e38a2247"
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
