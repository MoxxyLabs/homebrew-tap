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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.58/turnq-v0.1.0-alpha.58-aarch64-apple-darwin.tar.gz"
      sha256 "982b6421a79c58156ecb4b43498f7f613eba5fbc6659885a30bf8ab8c161a6f0"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.58/turnq-v0.1.0-alpha.58-x86_64-apple-darwin.tar.gz"
      sha256 "b82c423eb6414dda253f07885cfec49a78babd5f289833a03d0f40a4e92091c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.58/turnq-v0.1.0-alpha.58-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f88d064f3e89f4ebf3c382458ec0bf24f143ac6daa2f17cde5e3f1410fe30c60"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.58/turnq-v0.1.0-alpha.58-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b3d0d05f62f4044038a87e0845d1995d53934bd9ea1696798edd876d860be1d"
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
