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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.13/turnq-v0.1.0-alpha.13-aarch64-apple-darwin.tar.gz"
      sha256 "692e4b1ba0a1dc8aa3097b8d700480376cd6a5fe2f47e2d0c1477b0c58da0cdd"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.13/turnq-v0.1.0-alpha.13-x86_64-apple-darwin.tar.gz"
      sha256 "fe476381b8f04e7c5ebddd4ba7661b8da20c632bc9854e5bec3940166b955f2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.13/turnq-v0.1.0-alpha.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6af2c97b9b742c33f591ceb0734fda0c9440021826a8b5c00365bfcf5f93269f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.13/turnq-v0.1.0-alpha.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c4a93c58b0348ba2fb85e3ca736e58e26dab027386b7b3b2dc586b8a94d4b16"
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
