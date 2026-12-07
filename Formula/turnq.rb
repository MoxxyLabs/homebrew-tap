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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.47/turnq-v0.1.0-alpha.47-aarch64-apple-darwin.tar.gz"
      sha256 "a3f0691ddeef2c6d622c44706ef5d7ab9ac413ab6264f436b650c8667dfeaa3c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.47/turnq-v0.1.0-alpha.47-x86_64-apple-darwin.tar.gz"
      sha256 "f13934f18e1396872844379a2a56561add2feb9ec83fa15e802eca4ed709aef5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.47/turnq-v0.1.0-alpha.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a31b22a4db3e3c4b12372d2cf941a48fd71f347d03022839f1f1f652589b852"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.47/turnq-v0.1.0-alpha.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b34787c73306d80b2431a992e14e3d76121a8802a1aab83fa3279341e8d0c71"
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
