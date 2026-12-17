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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.68/turnq-v0.1.0-alpha.68-aarch64-apple-darwin.tar.gz"
      sha256 "1a1112d0c612ea4f85982bc414ea2f8a8c83e70468527c07bcfdb52ea4432d03"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.68/turnq-v0.1.0-alpha.68-x86_64-apple-darwin.tar.gz"
      sha256 "a5ceffc9878a7f1b94d23aaf6056f384c1765078dd4c566083d9c8816ea192e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.68/turnq-v0.1.0-alpha.68-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bcc2ec63f79dcb3b087fcfbe8200cf9be9181686322a169c1f8ec5674be15fdb"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.68/turnq-v0.1.0-alpha.68-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0fb414cba0e970f5345755e8faf99161e390528a0d20f15a761822f82ec70ef"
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
