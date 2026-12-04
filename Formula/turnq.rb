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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.15/turnq-v0.1.0-alpha.15-aarch64-apple-darwin.tar.gz"
      sha256 "efac94e2d425e6f290d44c6dde361edc15a4dc5e81910ddf21ac6f4c4f5a9727"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.15/turnq-v0.1.0-alpha.15-x86_64-apple-darwin.tar.gz"
      sha256 "06343c518b869cbbacfbff2225f1f940dff64e0b93e296c6fc0e5e1e02c8bd60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.15/turnq-v0.1.0-alpha.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6969cc470f92bd8d09e04341bf606963922ccdb5ab32533a643adb9528b316a3"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.15/turnq-v0.1.0-alpha.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf61cbbd1913c6b3726f2359b653fe8118fa03e7e40635408f5d5521c706c366"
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
