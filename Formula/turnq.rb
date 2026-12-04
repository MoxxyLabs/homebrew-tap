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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.14/turnq-v0.1.0-alpha.14-aarch64-apple-darwin.tar.gz"
      sha256 "77f5531f743c178abe9e2bbbe6fc620dc67177863fb7e1349c2c70b90832fd97"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.14/turnq-v0.1.0-alpha.14-x86_64-apple-darwin.tar.gz"
      sha256 "cfa319495e4c9ac631ab13de3ebe7a0e50ad8144fc4c529ee374e4ca8d934522"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.14/turnq-v0.1.0-alpha.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "273f19428f3ccd1319d089b4b011c568152d933e9d691048f1f78c844b69d0c9"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.14/turnq-v0.1.0-alpha.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "663451548c775b8685716984e062cc8405131773dd1daa921dfc46bfdded7170"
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
