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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.66/turnq-v0.1.0-alpha.66-aarch64-apple-darwin.tar.gz"
      sha256 "ee32639ecc9f26d904cb144aa92adcbb91107eb386f50a6978c28b541dac62df"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.66/turnq-v0.1.0-alpha.66-x86_64-apple-darwin.tar.gz"
      sha256 "e9c3861ba03287f4bb446cae71387990e243dbc5fa488feeb541812716314cc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.66/turnq-v0.1.0-alpha.66-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0038a92bddc42b1e09bb5f45dea3e3ace9a84fae2d4259d0972afdbe1ec2f9cf"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.66/turnq-v0.1.0-alpha.66-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5eb7e475eb9353096e3c64d630540d25f849bc79ad98fb622692ca98f740c87"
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
