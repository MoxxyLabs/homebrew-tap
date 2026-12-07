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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.39/turnq-v0.1.0-alpha.39-aarch64-apple-darwin.tar.gz"
      sha256 "a3389d3a5cb1ab6c3751548156ea5512579aa517237033c665cfca051fdf81dd"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.39/turnq-v0.1.0-alpha.39-x86_64-apple-darwin.tar.gz"
      sha256 "3b2bf606190f11bd27629587aa5f9afc21f15fbe8727e078f2a35c40cac109fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.39/turnq-v0.1.0-alpha.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9be3416df7ee025f1787e35ab7c5309464bedbfbf119a3029a649583861414bc"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.39/turnq-v0.1.0-alpha.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb1589be57dde81d4016ef8a5c429d48ecb08097a12a6074c3acaa1409fe389e"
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
