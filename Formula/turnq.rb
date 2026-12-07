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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.42/turnq-v0.1.0-alpha.42-aarch64-apple-darwin.tar.gz"
      sha256 "f08de76c841ac1063b02002ff6185081906512c412d1846feb259b793b4f4e62"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.42/turnq-v0.1.0-alpha.42-x86_64-apple-darwin.tar.gz"
      sha256 "23a0ab2d77c7505a1826f7e79f61da1a78d6ef88c04e9f4f3677c1ad1764b0ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.42/turnq-v0.1.0-alpha.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77e916e1fb61ffc43c5eb1fe8bd33a736dd2288bfe74966018efe79ee973ab30"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.42/turnq-v0.1.0-alpha.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c577840b653b96204a1f335033579052f768737d87f02bdb820cdca5d8f5386"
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
