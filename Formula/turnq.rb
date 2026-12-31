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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.85/turnq-v0.1.0-alpha.85-aarch64-apple-darwin.tar.gz"
      sha256 "7c70de2249641638c8f7e6fc1dfe56d527c094e47b9c5b84896bb808a6be2ad2"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.85/turnq-v0.1.0-alpha.85-x86_64-apple-darwin.tar.gz"
      sha256 "c5fa957bd185cc5410551056cc353bcb818acab3f8c5474d2e629e718a36ef1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.85/turnq-v0.1.0-alpha.85-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d4596ce2aa7c521c9a2fba4147fc25ad73f0c3c1c67d2ac9ec010a78d217255"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.85/turnq-v0.1.0-alpha.85-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4a30d3a66309ebd3612a37dedb209d0516c5f435438d99f93b48d0a37f8205b"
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
