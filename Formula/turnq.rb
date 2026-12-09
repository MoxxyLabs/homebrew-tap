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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.59/turnq-v0.1.0-alpha.59-aarch64-apple-darwin.tar.gz"
      sha256 "5df4589b6dfae705218eee2ff8a4dae49e127d63f2461057f3186886881ee23d"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.59/turnq-v0.1.0-alpha.59-x86_64-apple-darwin.tar.gz"
      sha256 "b907e71b3abe39e5837d7ad9e9059fe872f567a9ce71057844a9a56dba86833d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.59/turnq-v0.1.0-alpha.59-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e775a40730fad313af76162c818a7a777be2e42607e3f050ff6145cc289716f9"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.59/turnq-v0.1.0-alpha.59-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de25278909c47f2fd2f2b074f526142981e77c5a5989ede257ff3717ffa4f341"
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
