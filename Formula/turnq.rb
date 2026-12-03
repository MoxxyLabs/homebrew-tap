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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.9/turnq-v0.1.0-alpha.9-aarch64-apple-darwin.tar.gz"
      sha256 "03cc9a6070a8b8c0e561422441fc4ae328673057c8cec8ea4b19fde45af4bb1e"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.9/turnq-v0.1.0-alpha.9-x86_64-apple-darwin.tar.gz"
      sha256 "964e46f063c2aa7dc3eef8d14ba6f0f3bd11458e357df58624d25ec92cb99bae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.9/turnq-v0.1.0-alpha.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24d21e6bcfb1fb646f70bbbb27f57de0bfe5db0fb518248c6784394d8f41327a"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.9/turnq-v0.1.0-alpha.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "673ff8c0bf8659daa1f840a1a610c840fa36fecb6dd6d1439f61dcc23fe1004f"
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
