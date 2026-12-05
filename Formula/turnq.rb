class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "llama.cpp"

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.23/turnq-v0.1.0-alpha.23-aarch64-apple-darwin.tar.gz"
      sha256 "52484e8f369c52392e5b739a5d2ee155648fd55b21e538169e829a5bf773e8b4"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.23/turnq-v0.1.0-alpha.23-x86_64-apple-darwin.tar.gz"
      sha256 "a76a807bb5a8d2cc2d0f985657ade000a82954abcd734733463f7c04c750fc8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.23/turnq-v0.1.0-alpha.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4ef1d75b3de5263a358d9d4e48ecc5f3110867888ef93ff0cfee3533b57fa9e"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.23/turnq-v0.1.0-alpha.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a86addcc6fcc9114acc175ec2a2635603519ef301f9a6cbb8920d4d3bcb40c33"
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
