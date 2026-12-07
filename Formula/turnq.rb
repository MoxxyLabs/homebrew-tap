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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.51/turnq-v0.1.0-alpha.51-aarch64-apple-darwin.tar.gz"
      sha256 "2ae0eb527c008305f1a3e29a33a229415ac668223e242a4310fae83647a08a52"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.51/turnq-v0.1.0-alpha.51-x86_64-apple-darwin.tar.gz"
      sha256 "de51ba41abed6c2ed6e920319b4e22b17612a3515d178555836c99b3f959a066"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.51/turnq-v0.1.0-alpha.51-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58da715d960a90c7b9fe6a3ad789872e649fcb38baeb5dca7a580d855d20bca6"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.51/turnq-v0.1.0-alpha.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7be1b6640217207155aee6add0ec38008244640868d29cf7547297c187503893"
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
