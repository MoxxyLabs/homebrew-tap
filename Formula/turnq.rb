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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.55/turnq-v0.1.0-alpha.55-aarch64-apple-darwin.tar.gz"
      sha256 "9fce900ff68f13f7eba90c5668e9cb475ff92b5e9cbc09f037bc61e8bff2371d"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.55/turnq-v0.1.0-alpha.55-x86_64-apple-darwin.tar.gz"
      sha256 "edf8669bdd8dac12a645f7fa6d24e6307a4ad389c88b6688524eeca8292cf266"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.55/turnq-v0.1.0-alpha.55-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b581e6eb1df6dbb20bf9b060b726f5ea2a45458eca2be0cf9c009cf8d926bf8f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.55/turnq-v0.1.0-alpha.55-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "481853a6bfa489a36d78922a671cfee23f014ad6ffccbd1bcfc74314c8bf2ada"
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
