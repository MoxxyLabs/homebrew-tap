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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.4/turnq-v0.1.0-alpha.4-aarch64-apple-darwin.tar.gz"
      sha256 "38cd7b8f5fc7862db9f2c366e42753b9e64efccebfbdb12e4f10a32f657d889c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.4/turnq-v0.1.0-alpha.4-x86_64-apple-darwin.tar.gz"
      sha256 "d5b4fa8f2595874c8444687c88ca7a552683df078b8d5b277353b22fd07c4be0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.4/turnq-v0.1.0-alpha.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77cd351fb4a736d5696eaa0695cb6b132ba493439ceff3f7571330f4b7e194da"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.4/turnq-v0.1.0-alpha.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c5c8a8a29e82d999ed8c0ded3c4cafbceaa864f01c7815a570159996ca4b604"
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
