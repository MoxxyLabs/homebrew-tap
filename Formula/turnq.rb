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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.82/turnq-v0.1.0-alpha.82-aarch64-apple-darwin.tar.gz"
      sha256 "bcbec9543414491f0ec48587a06cdd888b680f4e4d4081a476dc05721f21159f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.82/turnq-v0.1.0-alpha.82-x86_64-apple-darwin.tar.gz"
      sha256 "f4ffb14a0812ff5e1d37c8e1a5385844ed2b06efcf67975af73c6c973b1a44b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.82/turnq-v0.1.0-alpha.82-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bdceeeaf43f237f953da1eaf4d09c13f51ed856c2d242cf1f9174bf4032c4eef"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.82/turnq-v0.1.0-alpha.82-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee0fc3c89d1333b99d05ee618b4647f8f0782339aafe8835278c2fa19129398d"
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
