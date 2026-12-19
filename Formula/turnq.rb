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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.71/turnq-v0.1.0-alpha.71-aarch64-apple-darwin.tar.gz"
      sha256 "90e5661ba72cda74c8a325b6c93c6ab09d04e1a4f78bd92318bb09b11db3b1bf"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.71/turnq-v0.1.0-alpha.71-x86_64-apple-darwin.tar.gz"
      sha256 "91bc2d9fa752eb328be1fb52f24c8172b6e115adac7e5b5be4dfc2ca48de6c1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.71/turnq-v0.1.0-alpha.71-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "411c941ee24e0a997147d872dc20013d379cdee90bfe6d9a6ce4cc216b1eedee"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.71/turnq-v0.1.0-alpha.71-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e19aa719ccfae14c91d637f7ae365c9a52c98e8bb31b73be9852d11596b0583"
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
