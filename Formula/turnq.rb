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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.78/turnq-v0.1.0-alpha.78-aarch64-apple-darwin.tar.gz"
      sha256 "4f1acfa96a9d7ec312d46489881608ed678893e14434699092eeb779ce6fb228"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.78/turnq-v0.1.0-alpha.78-x86_64-apple-darwin.tar.gz"
      sha256 "28e7af9844c93349fc138ef0161b318a906db1a0939938f2f086c9b46b2a06ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.78/turnq-v0.1.0-alpha.78-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88cc06fd518915ceb25d80c817887fd9cf1d276ffcf370c08ca62a9a1fbbffac"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.78/turnq-v0.1.0-alpha.78-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34f453540be729d951885d934f8bcdd071d8993d48b71458b06f8fd614390964"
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
