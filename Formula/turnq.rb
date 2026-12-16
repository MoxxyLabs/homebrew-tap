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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.67/turnq-v0.1.0-alpha.67-aarch64-apple-darwin.tar.gz"
      sha256 "429b2e544c3902c45f2a4ae2d5912f3c20d36d4c9d4860e3833664eb0e3f4c49"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.67/turnq-v0.1.0-alpha.67-x86_64-apple-darwin.tar.gz"
      sha256 "eea4f3cfd4cf8e4699893c24f14380303ecc77f05c71df95076c6e9df955ec47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.67/turnq-v0.1.0-alpha.67-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9575b15046a8e6b037411de5abac4f2e2e63ab6b1f555999d21fc77f87bbbcfd"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.67/turnq-v0.1.0-alpha.67-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ce3428b46107ee164ac5b173f84ef4522a27a60879ce17669089fbce922ab1d"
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
