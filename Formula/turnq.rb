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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.30/turnq-v0.1.0-alpha.30-aarch64-apple-darwin.tar.gz"
      sha256 "9502b17a6c21c863f04148a2e1a2ab6c9c0e4a27c2b887a862255a8ed5a1e5a4"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.30/turnq-v0.1.0-alpha.30-x86_64-apple-darwin.tar.gz"
      sha256 "bc2b5487a3dcbab5806b3c4ffee4449c273f374d1cd494c11870f3851ab773e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.30/turnq-v0.1.0-alpha.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5dd29fd67ac6ad6bd886400f85aeb440cbdf9f271ad234fd27e28d1163b01f34"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.30/turnq-v0.1.0-alpha.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b949972b028441f1a3dd9346b3830b334959880fa63b07c1c770d09de8d04d8b"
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
