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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.65/turnq-v0.1.0-alpha.65-aarch64-apple-darwin.tar.gz"
      sha256 "3cb1f4a5c6f99b9dcb2f2cb12879ca359812751027c3795c787f5920dfa8c9a5"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.65/turnq-v0.1.0-alpha.65-x86_64-apple-darwin.tar.gz"
      sha256 "0b572ca13375782330d44af9f71c36eef759f7944dd28d66a6842573ce23695b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.65/turnq-v0.1.0-alpha.65-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "790d095c07a481cea09e91d14ec1df151eeae9e0db4ecfdd8786bd4b5b2babe9"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.65/turnq-v0.1.0-alpha.65-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07c72f0dbc19dd484d7259282c7352c0ebf178e6245cfc96f1d9f86c91b4de5f"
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
