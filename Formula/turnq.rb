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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.52/turnq-v0.1.0-alpha.52-aarch64-apple-darwin.tar.gz"
      sha256 "180c8917055c911066bb9fa2d8bc51a1c673fab3a62f0cc9cfc0aa24caf64deb"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.52/turnq-v0.1.0-alpha.52-x86_64-apple-darwin.tar.gz"
      sha256 "8f07ba681385ef49ad889515ed568b068e9b0b0316d3ea820968783729224c00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.52/turnq-v0.1.0-alpha.52-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "adc7c240adec702da0b7e2e62dd7f97fca9a51fc8a5f3f4005b2f43d6b532637"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.52/turnq-v0.1.0-alpha.52-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0bc41c433c2b2b7eb05b44877085ee048c13038ea40d42110d2431c65305c04e"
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
