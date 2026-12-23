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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.79/turnq-v0.1.0-alpha.79-aarch64-apple-darwin.tar.gz"
      sha256 "96277be6aa254dcd5a426b33fb2a42f7d1a5e5c34a8b26a20fcfbe0b48e354e9"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.79/turnq-v0.1.0-alpha.79-x86_64-apple-darwin.tar.gz"
      sha256 "5ae4805e9d354e19681bb5c040a854a471431426a4bc642b75a0000618e09fd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.79/turnq-v0.1.0-alpha.79-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8213d764866272ea99854b44b9342f97761bbc514ae06f8ce903c06a1f7ea14b"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.79/turnq-v0.1.0-alpha.79-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc1f930c21db9e8a57cb7f6289b1f3fcc26279c98de209670c1cac866e560b31"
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
