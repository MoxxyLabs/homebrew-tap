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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.53/turnq-v0.1.0-alpha.53-aarch64-apple-darwin.tar.gz"
      sha256 "ffb0870d4c11b5426762a2b05866d85da7b9679833f623640ebcb04c0677559e"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.53/turnq-v0.1.0-alpha.53-x86_64-apple-darwin.tar.gz"
      sha256 "cbb51cc443a7d6c0f6b43e4759fc9990e2fb314fa8ac8431c21682530efdc6b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.53/turnq-v0.1.0-alpha.53-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63efcccfbcc42744f6ca66e72ee2ec4049cabfdc8c7e35f94bff38369dd80b17"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.53/turnq-v0.1.0-alpha.53-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c6be23bb885ad352ac9e235b8f3880111b141f448ee7bf54bfbf3e8d037141e"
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
