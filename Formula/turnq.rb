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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.10/turnq-v0.1.0-alpha.10-aarch64-apple-darwin.tar.gz"
      sha256 "8128ac8c0fc1cce3780230984b043153c9d5bbba167207c454e9a0dbeb149f8c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.10/turnq-v0.1.0-alpha.10-x86_64-apple-darwin.tar.gz"
      sha256 "b3cfc47f94680780872e75054c87e8b74a06ff2ca8611f0c9f6b3abdcc18850c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.10/turnq-v0.1.0-alpha.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdc383c3396b03691408b552a4fb8cbd36d8669e73a532ccef9f98293ec46015"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.10/turnq-v0.1.0-alpha.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cf2906e3879c66f7ef5d3bf4623d3a8c1515111bfdcde3b2efc2eb0414de599"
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
