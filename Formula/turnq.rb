class Turnq < Formula
  desc "Terminal for local and cloud LLMs with LoRA routing, evals, and foundry"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.11/turnq-v0.1.0-alpha.11-aarch64-apple-darwin.tar.gz"
      sha256 "4ebad4807f968fa49d84e88292afb3a993ad03dd7bc2614871dc0e7f709b5597"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.11/turnq-v0.1.0-alpha.11-x86_64-apple-darwin.tar.gz"
      sha256 "ce9c54e5358bb7085c3322e1d64dccc85c14eeb01cd335cdd95c069ea9205cec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.11/turnq-v0.1.0-alpha.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b48a691965aaa706bf813942b40e744412b4a2720f49598e4241da9ad0c9353"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.11/turnq-v0.1.0-alpha.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4bb15f599679a4e6215cf1fabccdddb0dddcd6a9f463ba54fd22d6fecedc8307"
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
