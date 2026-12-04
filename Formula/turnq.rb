class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.17/turnq-v0.1.0-alpha.17-aarch64-apple-darwin.tar.gz"
      sha256 "4f2f29c155d83edddc97c2c2d27c7c778fcc33e092e4a35306a6765b4953f899"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.17/turnq-v0.1.0-alpha.17-x86_64-apple-darwin.tar.gz"
      sha256 "515afd534a6b2fb4409827742287563f2253463efcbdab37292cac867101cd4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.17/turnq-v0.1.0-alpha.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0eecdfd9db23f0b4be1c767142f8579becf77740b44c7f0e9e48a8bdd0bcc89b"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.17/turnq-v0.1.0-alpha.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d65cf237d0526e234d6c81be066c64dc66652625326a98f4bae1c2877c2050a3"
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
