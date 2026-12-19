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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.69/turnq-v0.1.0-alpha.69-aarch64-apple-darwin.tar.gz"
      sha256 "e2f3ae164d005aa374282291136397fa720a6a68078d4ed8431dc6c95910fb2f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.69/turnq-v0.1.0-alpha.69-x86_64-apple-darwin.tar.gz"
      sha256 "ae4afa45087f3e2ab9aac9baf48d397a9f08c53eddfacbd0061e9ce1771b0185"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.69/turnq-v0.1.0-alpha.69-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0504524930d4867e4c7502878fe7af01bf884889917856ba4a8eda92dd037acc"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.69/turnq-v0.1.0-alpha.69-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71bb72ba52db6653dd56716375ebd31981fa4788fd66a63f04d02607f4929c4d"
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
